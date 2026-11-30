import Std

namespace LV.NOL.Y2022.G9.P4

def consecutive (start : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => consecutive start k * (start+k)

private theorem reduce (n m k : Nat) : consecutive n k % m = consecutive (n%m) k % m := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [consecutive]
    have same : (n+k)%m=(n%m+k)%m := by simp
    rw [Nat.mul_mod, Nat.mul_mod (consecutive (n%m) k), ih,same]

set_option maxRecDepth 2048 in
theorem eleven_consecutive (n : Nat) : 12^4 ∣ consecutive n 11 := by
  have binary : ∀ r : Fin 256, consecutive r.val 11 % 256 = 0 := by decide
  have ternary : ∀ r : Fin 81, consecutive r.val 11 % 81 = 0 := by decide
  have h₂ := (reduce n 256 11).trans (binary ⟨n%256,by omega⟩)
  have h₃ := (reduce n 81 11).trans (ternary ⟨n%81,by omega⟩)
  exact (show Nat.Coprime 256 81 by decide).mul_dvd_of_dvd_of_dvd (by omega) (by omega)

end LV.NOL.Y2022.G9.P4
