#!/usr/bin/env python3
"""
Concatenate the JPEG photos in a directory (sorted by filename) into one
PDF of A4 pages, placed in that same directory.

Usage:
    python jpegs_to_pdf.py <directory> <output.pdf> [options]

Example:
    python jpegs_to_pdf.py lv_amo_2026/agnese_babre agnese_babre.pdf

Each photo goes through these steps:
  1. Rotate according to the EXIF orientation tag (phone cameras store
     portrait photos sideways and set this tag).
  2. Crop to the paper: a rough crop that only cuts dark or strongly
     coloured background (table, chair) around the page. If the paper is not
     clearly detected, the photo is left uncropped. Turn off with --no-crop.
  3. Even out the lighting: estimate the paper's brightness across the photo
     (shadows, uneven light) and divide it out, so the paper becomes white
     and the ink stays dark. Colour is kept (graders' red marks matter).
     Turn off with --no-flatten.
  4. Scale to fit an A4 page at --dpi, centred on a white page, and encode
     as JPEG with --quality.

Needs Pillow and numpy only.
"""

import argparse
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter, ImageOps

# ---------------------------------------------------------------------------
# Tunable defaults (all can also be changed from the command line).
# ---------------------------------------------------------------------------
DEFAULT_DPI = 150          # page raster resolution; 150 is easy to read, 200 is sharper
DEFAULT_QUALITY = 60       # JPEG quality 1..95; 50-70 is a good size/legibility tradeoff
DEFAULT_GRAYSCALE = False  # True gives a much smaller PDF but loses red/blue ink colour
CROP_MARGIN = 0.01         # extra border kept around the detected paper (fraction of size)
MIN_CROP_AREA = 0.45       # the detected paper must cover at least this much of the photo
FLATTEN_STRENGTH = 1.0     # 0 = no lighting correction, 1 = full
WHITE_POINT = 0.92         # paper brightness that is mapped to pure white (after flattening)
BLACK_POINT = 0.10         # values below this become black (after flattening)

A4_MM = (210.0, 297.0)
JPEG_EXTS = {".jpg", ".jpeg", ".jpe"}


# ---------------------------------------------------------------------------
# Image processing
# ---------------------------------------------------------------------------
def find_paper_box(img: Image.Image):
    """Return (left, top, right, bottom) of the paper, or None if unsure.

    Works on a small copy: a pixel counts as paper when it is bright and
    nearly grey (low saturation). Rows and columns that are mostly paper
    give the bounding box. This removes a dark or coloured background, and
    does nothing when the background is itself white-ish (then the box is
    almost the whole photo anyway).
    """
    small = img.copy()
    small.thumbnail((600, 600))
    hsv = np.asarray(small.convert("HSV"), dtype=np.float32) / 255.0
    sat, val = hsv[..., 1], hsv[..., 2]

    # Bright threshold: halfway between the dark tail and the paper level.
    paper_level = np.percentile(val, 90)
    dark_level = np.percentile(val, 10)
    thr = max(0.45, (paper_level + dark_level) / 2)
    mask = (val > thr) & (sat < 0.30)
    # Ink and grid lines on the paper are not "paper" pixels, so smooth the
    # mask a bit before profiling.
    m_img = Image.fromarray((mask * 255).astype(np.uint8)).filter(ImageFilter.MaxFilter(5))
    m_img = m_img.filter(ImageFilter.MinFilter(5))
    mask = np.asarray(m_img) > 127

    h, w = mask.shape
    rows = np.where(mask.mean(axis=1) > 0.5)[0]
    cols = np.where(mask.mean(axis=0) > 0.5)[0]
    if rows.size == 0 or cols.size == 0:
        return None
    top, bottom = rows[0], rows[-1] + 1
    left, right = cols[0], cols[-1] + 1
    if (bottom - top) * (right - left) < MIN_CROP_AREA * h * w:
        return None

    sx, sy = img.width / w, img.height / h
    mx, my = CROP_MARGIN * img.width, CROP_MARGIN * img.height
    box = (
        max(0, int(left * sx - mx)),
        max(0, int(top * sy - my)),
        min(img.width, int(right * sx + mx)),
        min(img.height, int(bottom * sy + my)),
    )
    return box


def flatten_lighting(img: Image.Image, strength: float = FLATTEN_STRENGTH) -> Image.Image:
    """Divide out uneven illumination so that the paper becomes white."""
    if strength <= 0:
        return img
    # Estimate the background (paper) colour on a small copy, separately for
    # each channel (this also neutralises a yellow/blue colour cast): a max
    # filter removes thin dark strokes (ink, grid), a blur smooths it.
    small_w = 300
    scale = small_w / img.width
    small = img.resize((small_w, max(1, round(img.height * scale))), Image.BILINEAR)
    bg = small.filter(ImageFilter.MaxFilter(7)).filter(ImageFilter.GaussianBlur(6))
    bg = bg.resize(img.size, Image.BILINEAR)

    arr = np.asarray(img, dtype=np.float32) / 255.0
    bga = np.asarray(bg, dtype=np.float32) / 255.0
    bga = np.clip(bga, 0.15, 1.0)
    flat = arr / bga
    if strength < 1:
        flat = strength * flat + (1 - strength) * arr
    # Levels: paper -> white, strengthen the ink.
    flat = (flat - BLACK_POINT) / (WHITE_POINT - BLACK_POINT)
    flat = np.clip(flat, 0.0, 1.0)
    return Image.fromarray((flat * 255 + 0.5).astype(np.uint8), mode=img.mode)


def a4_page(img: Image.Image, dpi: int) -> Image.Image:
    """Scale img to fit an A4 page (portrait or landscape, as the image) on white."""
    pw, ph = (round(mm / 25.4 * dpi) for mm in A4_MM)
    if img.width > img.height:
        pw, ph = ph, pw
    scale = min(pw / img.width, ph / img.height)
    new_size = (max(1, round(img.width * scale)), max(1, round(img.height * scale)))
    img = img.resize(new_size, Image.LANCZOS)
    page = Image.new(img.mode, (pw, ph), "white")
    page.paste(img, ((pw - img.width) // 2, (ph - img.height) // 2))
    return page


def process(path: Path, args) -> Image.Image:
    with Image.open(path) as im:
        img = ImageOps.exif_transpose(im).convert("RGB")
    if args.crop:
        box = find_paper_box(img)
        if box:
            img = img.crop(box)
    # Downscale early (to about 1.5x the final size) to keep processing fast.
    target_long = round(max(A4_MM) / 25.4 * args.dpi * 1.5)
    if max(img.size) > target_long:
        img.thumbnail((target_long, target_long), Image.LANCZOS)
    if args.flatten:
        img = flatten_lighting(img, args.flatten_strength)
    if args.grayscale:
        img = img.convert("L")
    return a4_page(img, args.dpi)


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("directory", type=Path, help="directory with the JPEG files")
    p.add_argument("output", help="output PDF file name (written into the same directory)")
    p.add_argument("--dpi", type=int, default=DEFAULT_DPI, help=f"page resolution (default {DEFAULT_DPI})")
    p.add_argument("--quality", type=int, default=DEFAULT_QUALITY, help=f"JPEG quality 1-95 (default {DEFAULT_QUALITY})")
    p.add_argument("--grayscale", action="store_true", default=DEFAULT_GRAYSCALE, help="convert pages to grayscale (smaller file)")
    p.add_argument("--no-crop", dest="crop", action="store_false", help="do not crop to the paper")
    p.add_argument("--no-flatten", dest="flatten", action="store_false", help="do not correct lighting")
    p.add_argument("--flatten-strength", type=float, default=FLATTEN_STRENGTH, help="lighting correction 0..1 (default 1)")
    args = p.parse_args(argv)

    d = args.directory
    if not d.is_dir():
        sys.exit(f"Not a directory: {d}")
    files = sorted(f for f in d.iterdir() if f.is_file() and f.suffix.lower() in JPEG_EXTS)
    if not files:
        sys.exit(f"No JPEG files in {d}")

    out = d / Path(args.output).name
    if out.suffix.lower() != ".pdf":
        out = out.with_suffix(out.suffix + ".pdf")

    pages = []
    for f in files:
        print(f"  {f.name}", file=sys.stderr)
        pages.append(process(f, args))

    pages[0].save(
        out, "PDF", save_all=True, append_images=pages[1:],
        resolution=float(args.dpi), quality=args.quality, optimize=True,
    )
    size_mb = out.stat().st_size / 1e6
    print(f"Wrote {out} ({len(pages)} pages, {size_mb:.1f} MB)")


if __name__ == "__main__":
    main()
