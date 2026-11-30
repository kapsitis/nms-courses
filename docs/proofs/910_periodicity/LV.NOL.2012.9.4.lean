import Std

namespace LV.NOL.Y2012.G9.P4

def step (s : Nat × Nat) := (s.2,(s.1^2+s.2^2)%10)
def state : Nat → Nat × Nat
  | 0 => (1,1)
  | n+1 => step (state n)

private theorem cycle (n : Nat) : state (13+n) = state (1+n) := by
  induction n with
  | zero => decide
  | succ n ih => exact congrArg step ih

theorem term_2012 : (state (2012-1)).1 % 2 = 1 ∧ (state (2012-1)).1 = 5 := by
  have periodic (k : Nat) : state (7+12*k) = state 7 := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [show 7+12*(k+1)=13+(6+12*k) by omega, cycle,
          show 1+(6+12*k)=7+12*k by omega, ih]
  rw [show 2012-1=7+12*167 by decide, periodic]
  decide

end LV.NOL.Y2012.G9.P4
