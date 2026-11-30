import Std

namespace LV.AMO.Y2015.G9.P3

private def poly (x : Int) := x^5-5*x^3+4*x

theorem divisible (x : Int) : 120 ∣ x^5-5*x^3+4*x := by
  let r : Fin 120 := ⟨(x%120).toNat, by omega⟩
  have hr : (r.val : Int) = x%120 := by dsimp [r]; omega
  have table : ∀ i : Fin 120, poly i.val % 120 = 0 := by decide
  have h := table r
  rw [hr] at h
  have cong : poly x % 120 = poly (x%120) % 120 := by
    simp only [poly, Int.pow_succ, Int.pow_zero, Int.one_mul,
      Int.add_emod, Int.sub_emod, Int.mul_emod, Int.emod_emod]
  change 120 ∣ poly x
  omega

end LV.AMO.Y2015.G9.P3
