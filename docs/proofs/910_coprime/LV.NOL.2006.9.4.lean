import Std

namespace LV.NOL.Y2006.G9.P4

set_option maxRecDepth 2048 in
theorem unique_solution (x : Nat) :
    (0 < x ∧ x ≤ 2006 ∧ 5 ∣ x ∧ 7 ∣ x+1 ∧ 9 ∣ x+2 ∧ 11 ∣ x+3) ↔ x=1735 := by
  constructor
  · rintro ⟨_,bound,⟨k,rfl⟩,h₇,h₉,h₁₁⟩
    have check : ∀ i : Fin 402, 7 ∣ 5*i.val+1 → 9 ∣ 5*i.val+2 →
        11 ∣ 5*i.val+3 → 5*i.val=1735 := by decide
    exact check ⟨k,by omega⟩ h₇ h₉ h₁₁
  · rintro rfl; decide

end LV.NOL.Y2006.G9.P4
