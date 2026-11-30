import Std

namespace LV.VOL.Y2019.G10.P3

theorem never_square (n k : Nat) : 13^n + 7^n + 2019 ≠ k^2 := by
  have one (a : Nat) (h : a%3=1) : a^n%3=1 := by rw [Nat.pow_mod,h,Nat.one_pow]
  have h₁ := one 13 (by decide)
  have h₂ := one 7 (by decide)
  have sq : k^2%3 ≠ 2 := by
    rw [Nat.pow_mod]
    exact (show ∀ i : Fin 3, i.val^2%3 ≠ 2 by decide) ⟨k%3,by omega⟩
  omega

end LV.VOL.Y2019.G10.P3
