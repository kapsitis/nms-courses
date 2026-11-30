import Std

namespace LV.NOL.Y2016.G9.P2

-- Bit i of m selects position i, not its value (equal entries are allowed).
def chosen (n m : Nat) := (List.range n).filter (fun i => m.testBit i)
def total (f : Nat → Nat) (positions : List Nat) := (positions.map f).sum

private theorem reduce (f : Nat → Nat) (xs : List Nat) :
    total f xs % 4 = total (fun i => f i % 4) xs % 4 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (f x + total f xs) % 4 = (f x % 4 + total (fun i => f i % 4) xs) % 4
    omega

def good (n : Nat) (f : Nat → Nat) (m : Fin (2^n)) : Prop :=
  2 ≤ (chosen n m.val).length ∧ total f (chosen n m.val) % 4 = 0

instance (n f m) : Decidable (good n f m) := by unfold good; infer_instance

theorem five_suffice (f : Nat → Nat) : ∃ m, good 5 f m := by
  let r (i : Nat) : Fin 4 := ⟨f i % 4, Nat.mod_lt _ (by decide)⟩
  let residues (a b c d e : Fin 4) (i : Nat) : Nat :=
    match i with | 0 => a | 1 => b | 2 => c | 3 => d | _ => e
  have finite : ∀ a b c d e : Fin 4, ∃ m, good 5 (residues a b c d e) m := by decide +revert
  obtain ⟨m,hn,hs⟩ := finite (r 0) (r 1) (r 2) (r 3) (r 4)
  refine ⟨m,hn,?_⟩
  rw [reduce]
  unfold total at hs ⊢
  rw [List.map_congr_left (f := fun i => f i % 4)
    (g := residues (r 0) (r 1) (r 2) (r 3) (r 4))]
  · exact hs
  · intro i hi
    have lt := List.mem_range.mp (List.mem_filter.mp hi).1
    match i with
    | 0 | 1 | 2 | 3 | 4 => rfl
    | n+5 => omega

theorem four_can_fail : ∃ f : Nat → Nat, (∀ i, 0 < f i) ∧ ¬ ∃ m, good 4 f m :=
  ⟨fun i => if i = 0 then 4 else 1, by intro i; dsimp; split <;> decide, by decide⟩

end LV.NOL.Y2016.G9.P2
