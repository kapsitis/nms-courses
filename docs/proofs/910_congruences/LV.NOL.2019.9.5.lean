import Std

namespace LV.NOL.Y2019.G9.P5

-- Fin (10^k) allows leading zeroes, including the empty suffix when k = 0.
def works (k : Nat) := ∃ suffix : Fin (10^k), 2019 ∣ 3456*10^k + suffix.val

theorem shortest_suffix : works 3 ∧ ∀ k, k < 3 → ¬ works k := by
  constructor
  · exact ⟨⟨528, by decide⟩, by decide⟩
  · intro k hk
    have small : k=0 ∨ k=1 ∨ k=2 := by omega
    rcases small with rfl|rfl|rfl <;> unfold works <;> decide

end LV.NOL.Y2019.G9.P5
