import Std

namespace LV.NOL.Y2007.G9.P5

abbrev Board := Fin 10 → Fin 10 → Fin 10
def entry (b : Board) (i j : Fin 10) := (b i j).val + 1

def legal (b : Board) := ∀ i j k l : Fin 10, (i ≠ k ∨ j ≠ l) →
  i.val ≤ k.val+1 → k.val ≤ i.val+1 → j.val ≤ l.val+1 → l.val ≤ j.val+1 →
  (entry b i j).gcd (entry b k l) = 1

private def lo (i : Fin 5) : Fin 10 := ⟨2*i.val,by omega⟩
private def hi (i : Fin 5) : Fin 10 := ⟨2*i.val+1,by omega⟩

-- Count the cells by traversing the 25 disjoint two-by-two tiles.
def tile (b : Board) (ij : Fin 5 × Fin 5) :=
  let (i,j) := ij
  [entry b (lo i) (lo j), entry b (lo i) (hi j),
   entry b (hi i) (lo j), entry b (hi i) (hi j)]
def tiles := (List.finRange 5).flatMap (fun i => (List.finRange 5).map (i,·))
def cells (b : Board) := tiles.flatMap (tile b)

private def score (xs : List Nat) := xs.count 1 + xs.count 5 + xs.count 7

-- In a tile at most one entry is even and at most one is divisible by 3.
-- The remaining entries belong to {1,5,7}.
private theorem tile_bound (b : Board) (h : legal b) (ij : Fin 5 × Fin 5) :
    2 ≤ score (tile b ij) := by
  obtain ⟨i,j⟩ := ij
  have localBound : ∀ a b c d : Fin 10,
      let w := a.val+1; let x := b.val+1; let y := c.val+1; let z := d.val+1
      w.gcd x=1 → w.gcd y=1 → w.gcd z=1 → x.gcd y=1 → x.gcd z=1 → y.gcd z=1 →
      2 ≤ score [w,x,y,z] := by decide
  apply localBound (b (lo i) (lo j)) (b (lo i) (hi j))
    (b (hi i) (lo j)) (b (hi i) (hi j))
  all_goals apply h <;> simp [lo,hi,Fin.ext_iff] <;> omega

theorem repeated_entry (b : Board) (h : legal b) :
    (∃ d, 15 ≤ (cells b).count d) ∧ (∃ d, 17 ≤ (cells b).count d) := by
  have bound (ts : List (Fin 5 × Fin 5)) : 2*ts.length ≤ score (ts.flatMap (tile b)) := by
    induction ts with
    | nil => exact Nat.zero_le _
    | cons t ts ih =>
      have ht := tile_bound b h t
      simp only [List.flatMap_cons,score,List.count_append,List.length_cons] at *
      omega
  have total := bound tiles
  change 2*25 ≤ score (cells b) at total
  unfold score at total
  have pigeon : 17 ≤ (cells b).count 1 ∨ 17 ≤ (cells b).count 5 ∨ 17 ≤ (cells b).count 7 := by omega
  rcases pigeon with h|h|h
  · exact ⟨⟨1,by omega⟩,⟨1,h⟩⟩
  · exact ⟨⟨5,by omega⟩,⟨5,h⟩⟩
  · exact ⟨⟨7,by omega⟩,⟨7,h⟩⟩

end LV.NOL.Y2007.G9.P5
