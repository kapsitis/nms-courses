import Std

namespace LV.VOL.Y2012.G10.P3

-- Append k copies of digit d on the right of a decimal prefix.
def run (n d : Nat) : Nat → Nat
  | 0 => n
  | k+1 => 10*run n d k + d

inductive NoZero : Nat → Prop where
  | first (d : Nat) : 0 < d → d < 10 → NoZero d
  | append : NoZero n → 0 < d → d < 10 → NoZero (10*n+d)

private theorem keep (h : NoZero n) (pos : 0 < d) (lt : d < 10) (k : Nat) :
    NoZero (run n d k) := by
  induction k with
  | zero => exact h
  | succ k ih => exact .append ih pos lt

private theorem formula (n d k : Nat) : 9*run n d k+d = (9*n+d)*10^k := by
  induction k with
  | zero => simp [run]
  | succ k ih =>
    calc 9*run n d (k+1)+d = (9*run n d k+d)*10 := by simp only [run]; omega
         _ = _ := by rw [ih,Nat.pow_succ,Nat.mul_assoc]

-- (66...6)^2 has k fours, a three, k fives, then a six.
theorem square_no_zero (k : Nat) : NoZero ((run 6 6 k)^2) := by
  let mid := 10*run 0 4 k+3
  have pattern : (run 6 6 k)^2 = 10*run mid 5 k+6 := by
    have h₁ := formula 6 6 k
    have h₂ := formula 0 4 k
    have h₃ := formula mid 5 k
    dsimp [mid] at h₃
    grind
  rw [pattern]
  apply NoZero.append (keep _ (by decide) (by decide) k) (by decide) (by decide)
  cases k with
  | zero => exact .first 3 (by decide) (by decide)
  | succ k =>
    have h : run 0 4 (k+1) = run 4 4 k := by
      have := formula 0 4 (k+1)
      have := formula 4 4 k
      simp [Nat.pow_succ] at *
      omega
    exact .append (h ▸ keep (.first 4 (by decide) (by decide)) (by decide) (by decide) k)
      (by decide) (by decide)

end LV.VOL.Y2012.G10.P3
