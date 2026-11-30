import Std

namespace LV.VOL.Y2011.G10.P4

-- Horner evaluation, constant coefficient first.
def eval (x : Int) : List Int → Int
  | [] => 0
  | a :: as => a + x*eval x as

theorem impossible (coeffs : List Int) : ¬ (eval 2011 coeffs=100 ∧ eval 11 coeffs=1000) := by
  have cong : eval 2011 coeffs % 2000 = eval 11 coeffs % 2000 := by
    induction coeffs with
    | nil => rfl
    | cons a as ih =>
      simp only [eval]
      rw [Int.add_emod, Int.add_emod a (11*_),
          Int.mul_emod, Int.mul_emod 11, ih]
      rfl
  omega

end LV.VOL.Y2011.G10.P4
