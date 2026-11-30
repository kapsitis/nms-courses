import Std

namespace LV.AMO.Y2016.G10.P2

theorem impossible : ¬ ∃ x y z : Int, x^3 - 2016*x*y*z = 120 := by
  rintro ⟨x,y,z,h⟩
  have modEq := congrArg (· % 9) h
  simp only [Int.sub_emod, Int.pow_succ, Int.pow_zero, Int.one_mul,
    Int.mul_emod, Int.emod_emod] at modEq
  have r : x%9=0 ∨ x%9=1 ∨ x%9=2 ∨ x%9=3 ∨ x%9=4 ∨ x%9=5 ∨ x%9=6 ∨ x%9=7 ∨ x%9=8 := by omega
  rcases r with h|h|h|h|h|h|h|h|h <;> simp [h] at modEq

end LV.AMO.Y2016.G10.P2
