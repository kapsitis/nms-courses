import Std

namespace LV.AMO.Y2016.G9.P4

-- n digits of fuel suffice for any positive n; stop as soon as the quotient is zero.
private def productAux : Nat → Nat → Nat
  | 0, _ | _, 0 => 1
  | fuel+1, n+1 =>
    let v := n+1
    (if v%10 = 0 then 1 else v%10) * productAux fuel (v/10)

def digitProduct (n : Nat) := productAux n n

def step (s : Nat × Nat) := (s.2, digitProduct s.1 * digitProduct s.2)

-- After n steps the first coordinate is term n+1.
def state : Nat → Nat × Nat
  | 0 => (1,2)
  | n+1 => step (state n)

private theorem cycle (k : Nat) : state (6+10*k) = state 6 := by
  have shift (n : Nat) : state (16+n) = state (6+n) := by
    induction n with
    | zero => decide
    | succ n ih => exact congrArg step ih
  induction k with
  | zero => rfl
  | succ k ih => rw [show 6+10*(k+1)=16+10*k by omega, shift, ih]

theorem term_2016 : (state (2016-1)).1 = 160 := by
  have advance (n m k : Nat) (h : state n = state m) : state (n+k) = state (m+k) := by
    induction k with
    | zero => exact h
    | succ k ih => exact congrArg step ih
  rw [show 2016-1=6+10*200+9 by decide, advance _ _ 9 (cycle 200)]
  decide

end LV.AMO.Y2016.G9.P4
