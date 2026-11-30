import Std

namespace LV.VOL.Y2013.G10.P4

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib n + fib (n+1)

private theorem period (n : Nat) : fib (n+6)%4=fib n%4 ∧ fib (n+7)%4=fib (n+1)%4 := by
  induction n with
  | zero => decide
  | succ n ih =>
    refine ⟨ih.2,?_⟩
    change (fib (n+6)+fib (n+7))%4 = (fib n+fib (n+1))%4
    omega

private theorem growth (n : Nat) : 0 < fib (n+1) ∧ n+1 ≤ fib (n+2) := by
  induction n with
  | zero => decide
  | succ n ih =>
    change 0 < fib (n+2) ∧ n+2 ≤ fib (n+1) + fib (n+2)
    omega

theorem unbounded_nonsquares (bound : Nat) :
    ∃ n, bound < fib n ∧ ∀ k : Nat, fib n ≠ k^2 := by
  have residue (m : Nat) : fib (6*m+3)%4=2 := by
    induction m with
    | zero => decide
    | succ m ih => rw [show 6*(m+1)+3=(6*m+3)+6 by omega, (period _).1, ih]
  have size := (growth (6*bound+1)).2
  change 6*bound+2 ≤ fib (6*bound+3) at size
  refine ⟨6*bound+3, by omega, ?_⟩
  intro k eq
  have r := residue bound
  rw [eq,Nat.pow_mod] at r
  have check : ∀ i : Fin 4, i.val^2%4 ≠ 2 := by decide
  exact check ⟨k%4,by omega⟩ r

end LV.VOL.Y2013.G10.P4
