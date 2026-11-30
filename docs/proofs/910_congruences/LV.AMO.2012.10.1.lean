import Std

namespace LV.AMO.Y2012.G10.P1

def Prime (n : Nat) := 2 ≤ n ∧ ∀ d, 2 ≤ d → d < n → n % d ≠ 0

theorem is_cube (p : Nat) (hp : Prime p) (hq : Prime (14*p^2+1)) :
    ∃ k : Nat, 0 < k ∧ 14*p^2-1 = k^3 := by
  have h := hp.1
  have hbig : 3 < 14*p^2+1 := by
    have := Nat.pow_pos (show 0 < p by omega) (n := 2)
    omega
  have hn := hq.2 3 (by decide) hbig
  have sq := Nat.mul_mod p p 3
  have modEq := Nat.add_mod (14*p^2) 1 3
  rw [Nat.mul_mod 14, Nat.pow_two, sq] at modEq
  have r : p%3=0 ∨ p%3=1 ∨ p%3=2 := by omega
  rcases r with r|r|r
  · have eq : p=3 := by
      by_cases hg : 3 < p
      · exact False.elim (hp.2 3 (by decide) hg r)
      · omega
    subst p; exact ⟨5, by decide, by decide⟩
  all_goals simp [r, ← Nat.pow_two] at modEq; omega

end LV.AMO.Y2012.G10.P1
