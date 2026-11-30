import Std

namespace LV.NOL.Y2010.G10.P4

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

private theorem four_dvd (k : Nat) : 4 ∣ fact (k+4) := by
  induction k with
  | zero => decide
  | succ k ih => exact Nat.dvd_mul_left_of_dvd ih _

theorem solutions (x y : Nat) : x^3 = fact y + 2 ↔ x=2 ∧ y=3 := by
  constructor
  · intro h
    have small : y < 4 := by
      by_cases hy : y < 4
      · exact hy
      · have d := four_dvd (y-4)
        rw [show y-4+4=y by omega] at d
        have check : ∀ r : Fin 4, r.val^3%4 ≠ 2 := by decide
        have t := check ⟨x%4,Nat.mod_lt _ (by decide)⟩
        change (x%4)^3%4 ≠ 2 at t
        rw [← Nat.pow_mod] at t
        omega
    have bound : fact y ≤ 6 := (show ∀ i : Fin 4, fact i.val ≤ 6 by decide) ⟨y,small⟩
    have hx : x < 3 := by
      by_cases h' : 3 ≤ x
      · have := Nat.pow_le_pow_left h' 3
        omega
      · omega
    exact (show ∀ i : Fin 3, ∀ j : Fin 4, i.val^3=fact j.val+2 →
      i.val=2 ∧ j.val=3 by decide) ⟨x,hx⟩ ⟨y,small⟩ h
  · rintro ⟨rfl,rfl⟩; decide

end LV.NOL.Y2010.G10.P4
