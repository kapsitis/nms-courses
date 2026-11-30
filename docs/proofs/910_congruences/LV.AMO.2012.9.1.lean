import Std

namespace LV.AMO.Y2012.G9.P1

-- A positive divisor of n > 0 is at most n, so range (n+1) suffices.
def positiveDivisors (n : Nat) : List Nat :=
  (List.range (n + 1)).filter (fun d => d > 0 && n % d == 0)

theorem twelve_divisors : ∃ n : Nat, 0 < n ∧ (positiveDivisors n).length = 12 :=
  ⟨60, by decide, by decide⟩

end LV.AMO.Y2012.G9.P1
