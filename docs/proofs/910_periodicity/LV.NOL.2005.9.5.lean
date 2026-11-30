import Std

namespace LV.NOL.Y2005.G9.P5

abbrev Window := Nat × Nat × Nat × Nat
def step : Window → Window
  | (a,b,c,d) => (b,c,d,(a+b+c+d)%10)

def state : Nat → Window
  | 0 => (1,2,3,4)
  | n+1 => step (state n)

-- The parity window has period five, even though the full digit window does not.
def bits : Window → Window
  | (a,b,c,d) => (a%2,b%2,c%2,d%2)

private theorem liftStep (s t : Window) (h : bits s = bits t) :
    bits (step s) = bits (step t) := by
  rcases s with ⟨a,b,c,d⟩; rcases t with ⟨e,f,g,i⟩
  simp [bits,step] at h ⊢
  omega

private theorem period (n : Nat) : bits (state (n+5)) = bits (state n) := by
  induction n with
  | zero => decide
  | succ n ih => exact liftStep _ _ ih

private theorem reduceBits (n : Nat) : bits (state n) = bits (state (n%5)) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 5
    · rw [Nat.mod_eq_of_lt h]
    · calc bits (state n) = bits (state (n-5)) := by
             simpa only [show n-5+5=n by omega] using period (n-5)
           _ = bits (state ((n-5)%5)) := ih _ (by omega)
           _ = _ := by rw [show (n-5)%5=n%5 by omega]

set_option maxRecDepth 8192 in
theorem answers : (∀ n, state n ≠ (2,0,0,5)) ∧ ∃ n > 0, state n = (1,2,3,4) := by
  constructor
  · intro n
    have check : ∀ i : Fin 5, bits (state i.val) ≠ bits (2,0,0,5) := by decide
    exact fun h => check ⟨n%5,by omega⟩ ((reduceBits n).symm.trans (congrArg bits h))
  · exact ⟨1560,by decide,by decide⟩

end LV.NOL.Y2005.G9.P5
