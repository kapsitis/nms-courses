import Std

namespace LV.AMO.Y2018.G10.P4

set_option maxRecDepth 4096 in
theorem divisible_252 (x : Nat) : 252 ∣ x^8 - x^2 := by
  have check : ∀ r : Fin 252, r.val^8 % 252 = r.val^2 % 252 := by decide
  have h := check ⟨x%252, Nat.mod_lt _ (by decide)⟩
  change (x%252)^8 % 252 = (x%252)^2 % 252 at h
  rw [← Nat.pow_mod, ← Nat.pow_mod] at h
  omega

end LV.AMO.Y2018.G10.P4
