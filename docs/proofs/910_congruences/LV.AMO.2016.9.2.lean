import Std

namespace LV.AMO.Y2016.G9.P2

theorem no_integer_solution : ¬ ∃ x y z : Int, x^3 - 2016*x*y*z = 10 := by
  rintro ⟨x,y,z,h⟩
  have modEq := congrArg (· % 7) h
  simp only [Int.sub_emod, Int.pow_succ, Int.pow_zero, Int.one_mul,
    Int.mul_emod, Int.emod_emod] at modEq
  have bound := Int.emod_lt_of_pos x (by decide : (0:Int) < 7)
  have nonneg := Int.emod_nonneg x (by decide : (7:Int) ≠ 0)
  have cases : x%7=0 ∨ x%7=1 ∨ x%7=2 ∨ x%7=3 ∨ x%7=4 ∨ x%7=5 ∨ x%7=6 := by omega
  rcases cases with h|h|h|h|h|h|h <;> simp [h] at modEq

end LV.AMO.Y2016.G9.P2
