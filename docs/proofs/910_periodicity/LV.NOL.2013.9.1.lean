import Std

namespace LV.NOL.Y2013.G9.P1

theorem square_suffix : ∃ n : Nat, 0 < n ∧ n^2 % 10^9 = 987654321 :=
  ⟨111111111, by decide, by decide⟩

end LV.NOL.Y2013.G9.P1
