import Std

namespace LV.NOL.Y2009.G9.P2

theorem four_digit_square (n : Nat) : (1000 ≤ n ∧ n < 10000 ∧ n=(n%100)^2) ↔ n=5776 := by
  constructor
  · rintro ⟨lo,_,eq⟩
    have check : ∀ r : Fin 100, 1000 ≤ r.val^2 → r.val^2%100=r.val → r.val^2=5776 := by decide
    have fixed := congrArg (· % 100) eq.symm
    exact eq.trans (check ⟨n%100,by omega⟩ (eq ▸ lo) fixed)
  · rintro rfl; decide

end LV.NOL.Y2009.G9.P2
