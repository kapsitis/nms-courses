import Std

namespace LV.AMO.Y2022B.G9.P1

-- A ranges from 1 through 9; B ranges from 0 through 9, including A.
def palindromes : List Nat :=
  (List.range' 1 9).flatMap fun a => (List.range 10).map fun b => 1001*a + 110*b

theorem ten_numbers :
    let hits := palindromes.filter (fun n => n%99 == 0)
    hits.Nodup ∧ hits.length = 10 := by decide

end LV.AMO.Y2022B.G9.P1
