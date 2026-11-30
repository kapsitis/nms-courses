import Std

namespace LV.VOL.Y2015.G10.P2

theorem divisible_ten (n : Nat) : 10 ∣ 3*n^5+5*n^4-8*n := by
  have check : ∀ r : Fin 10, (3*r.val^5+5*r.val^4)%10=(8*r.val)%10 := by decide
  have t := check ⟨n%10,by omega⟩
  have h : (3*n^5+5*n^4)%10=(8*n)%10 := by
    simpa only [Nat.add_mod, Nat.mul_mod, Nat.pow_mod n, Nat.mod_mod] using t
  omega

end LV.VOL.Y2015.G10.P2
