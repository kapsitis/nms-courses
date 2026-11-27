---
layout: default
title: "9.3.B. Kongruences: Neiespējamība pēc moduļa"
permalink: /matf910/26_27/910_congruences/class2/

docx_header: "9.3.B. Kongruences: Neiespējamība pēc moduļa"
docx_footer: "ĀVĢ 9.-10.klašu matemātikas fakultatīvs"
docx_font: "Calibri"
docx_fontsize: 10
docx_heading_font: "Calibri Light"
docx_heading_color: "2F5496"
docx_heading1_size: 14
geometry: "a4paper, top=2.54cm, bottom=2.54cm, left=2.54cm, right=2.54cm"
---
# 9.3.B. Kongruences: Neiespējamība pēc moduļa

Lai pierādītu, ka vienādojumam **nav** atrisinājuma (izteiksme **nekad** nav
kvadrāts, **nav** pirmskaitlis), izvēlas moduli $m$ un parāda, ka pēc tā abas
puses nevar sakrist **nevienā** atlikumu klasē.

**Kvadrātu un kubu atlikumi** (tabulas pārbaudi pats; ērti lietot
$(-x)^2 \equiv x^2$):

| modulis | $x^2$ dod | | modulis | $x^3$ dod |
|:---:|:---|---|:---:|:---|
| $3$ | $0, 1$ | | $7$ | $0, \pm 1$ |
| $4$ | $0, 1$ | | $9$ | $0, \pm 1$ |
| $5$ | $0, \pm 1$ | | | |
| $8$ | $0, 1, 4$ | | | |

**Kā izvēlēties moduli.**

* Lai pazūd lielie koeficienti: pie $2016xyz$ der $4, 7, 8, 9$.
* Lai pakāpēm ir maz atlikumu: kvadrātiem — $3, 4, 8$; kubiem — $7, 9$.
* Lai pakāpju bāzes ir $\pm 1$: $13^n + 7^n \equiv 1 + 1 \pmod 3$.
* Ja modulis "neder" (abas puses var sakrist) — mēģini citu vai šķiro
  gadījumus pēc $n$ paritātes.

**1.piemērs:** Vai var atrast tādus veselus skaitļus $x, y$ un $z$, ka
$x^3 - 2016xyz = 120$?

* *Izpēte:* $2016 = 2^5 \cdot 3^2 \cdot 7$. Pārbaudi moduļus $4$, $7$, $9$ —
  pēc kura no tiem $x^3$ nevar dot vajadzīgo atlikumu?

<!--
LV.AMO.2016.10.2 — mod 4: x^3 ≡ 0 iespējams; mod 7: x^3 ≡ 1 iespējams;
mod 9: x^3 ≡ 3, bet kubi dod tikai 0, ±1. Nē.
-->

**2.piemērs:** Pierādīt, ka nevienai naturālai $n$ vērtībai izteiksmes
$13^n + 7^n + 2019$ vērtība nav naturāla skaitļa kvadrāts!

* *Pārformulēšana:* Meklē moduli, pēc kura $13$ un $7$ abi ir $\pm 1$ un
  $2019$ ir vienkāršs. Pēc $\bmod 4$ pāra $n$ gadījumā nekas neiznāk — kāpēc?

<!--
LV.VOL.2019.10.3 — mod 3: 13 ≡ 7 ≡ 1, 2019 ≡ 0 ⇒ izteiksme ≡ 2,
bet kvadrāti dod 0 vai 1.
-->

**3.piemērs:** Pierādīt, ka no jebkuriem trim naturālu skaitļu kvadrātiem
var izvēlēties divus tā, ka to summa vai starpība dalās ar $5$.

* *Izpēte:* Kvadrāti pēc $\bmod 5$ dod tikai $0, 1, 4$. Ja divi atlikumi
  sakrīt — ko var teikt par starpību? Ja visi dažādi — kurus divus saskaitīt?

<!--
LV.NOL.2016.10.2 — vienādi atlikumi ⇒ starpība dalās ar 5; citādi atlikumi
0, 1, 4 un 1 + 4 = 5.
-->


---

## 1.uzdevums (LV.AMO.2012.10.1)

Pierādi: ja $p$ un $14p^{2}+1$ ir pirmskaitļi, tad $14p^{2}-1$ ir naturāla
skaitļa kubs.

<!--
Ja p ≠ 3, tad p^2 ≡ 1 (mod 3) ⇒ 14p^2 + 1 ≡ 15 ≡ 0 (mod 3) un > 3 — nav
pirmskaitlis. Tātad p = 3: 14·9 − 1 = 125 = 5^3.
-->


## 2.uzdevums (LV.SOL.2018.11.1)

Pierādīt, ka no patvaļīgiem pieciem naturāliem skaitļiem var izvēlēties
divus tādus skaitļus, kuru kvadrāti, dalot ar $7$, dod vienādus atlikumus!

<!--
Kvadrāti pēc mod 7 dod tikai 0, 1, 2, 4 — četras kastes, pieci skaitļi.
Dirihlē princips.
-->


## 3.uzdevums (LV.NOL.2018.9.4)

Vai var atrast tādus veselus skaitļus $x$ un $y$, ka
$20x^{3}-17y^{2}+1=2018$?

<!--
20x^3 − 17y^2 = 2017. Pēc mod 4: 20x^3 ≡ 0, −17y^2 ≡ −y^2, 2017 ≡ 1 ⇒
y^2 ≡ −1 ≡ 3 (mod 4) — neiespējami. Nē.
-->


## 4.uzdevums (LV.NOL.2016.11.2)

Pierādīt, ka starp jebkuriem pieciem naturālu skaitļu kvadrātiem var atrast
divus tādus, ka to summa vai starpība dalās ar $13$.

<!--
Kvadrāti pēc mod 13 dod 0, 1, 3, 4, 9, 10, 12. Kastes:
{0}, {1, 12}, {3, 10}, {4, 9} — katrā kastē divi atlikumi ir vienādi vai
pretēji (summa ≡ 0). Pieci kvadrāti, četras kastes ⇒ divi vienā kastē ⇒
to starpība vai summa dalās ar 13.
Salīdzini ar LV.NOL.2016.10.2 (trīs kvadrāti, modulis 5).
-->


## 5.uzdevums (LV.AMO.2023.11.5)

Atrisināt veselos skaitļos vienādojumu $17a^2 - 7b^2 + c^2 = 2023$.

<!--
Pēc mod 8: 17 ≡ 1, −7 ≡ 1 ⇒ a^2 + b^2 + c^2 ≡ 2023 ≡ 7 (mod 8). Trīs
kvadrātu (0, 1, 4) summa nekad nedod 7. Atrisinājumu nav.
-->


## 6.uzdevums (LV.NOL.2010.10.4)

Atrisināt naturālos skaitļos vienādojumu $x^{3}=y!+2$.

<!--
Ja y ≥ 4, tad y! dalās ar 8 ⇒ x^3 ≡ 2 (mod 8): x pāra ⇒ x^3 ≡ 0 (mod 8),
pretruna. Pārbauda y = 1, 2, 3: y! + 2 = 3, 4, 8 ⇒ x = 2, y = 3.
Kombinācija: neiespējamība lieliem y + pārlase mazajiem.
-->


## 7.uzdevums (LV.VOL.2004.11.2)

Kādiem pirmskaitļiem $a$ un $b$ skaitlis $a^{2}+3ab+b^{2}$ ir naturāla
skaitļa kvadrāts?

<!--
Atbilde: {a, b} = {3, 7} (9 + 63 + 49 = 121 = 11^2).
Ja ne a, ne b nedalās ar 3, tad a^2 ≡ b^2 ≡ 1, 3ab ≡ 0 ⇒ izteiksme ≡ 2
(mod 3) — nav kvadrāts. Tātad viens no tiem ir 3, piem. a = 3:
b^2 + 9b + 9 = n^2 ⇒ (2b + 9)^2 − 45 = (2n)^2 ⇒ (2b + 9 − 2n)(2b + 9 + 2n) = 45.
Pārlase: 1·45 ⇒ b = 7; 3·15 ⇒ b = 0; 5·9 ⇒ b < 0.
Kombinācija: kvadrāti pēc mod 3 + sadalīšana reizinātājos (8. temats).
-->


## 8.uzdevums (LV.VOL.2011.11.3)

Atrast visus pirmskaitļus $p$, kuriem skaitlis $p^{p^{2}-5}+2$ arī ir
pirmskaitlis.

<!--
Atbilde: p = 3 (3^4 + 2 = 83). p = 2: kāpinātājs −1, neder.
Ja p > 3, tad p ≡ ±1 (mod 3), un p^2 − 5 ir pāra ⇒ p^(p^2−5) ≡ 1 (mod 3) ⇒
p^(p^2−5) + 2 dalās ar 3 un ir lielāks par 3.
Kombinācija: kongruences + pirmskaitļi + kāpinātāja paritāte.
-->
