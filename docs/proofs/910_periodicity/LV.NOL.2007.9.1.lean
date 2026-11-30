import Std

namespace LV.NOL.Y2007.G9.P1

def prime (n : Nat) : Bool := 2 ≤ n && (List.range n).all (fun d => d < 2 || n%d != 0)

-- Pick the tens and units in order, removing each occurrence before the next pick.
def sums : Nat → List Nat → List Nat
  | 0, ds => if ds.isEmpty then [0] else []
  | k+1, ds => ds.flatMap fun t =>
      let left := ds.erase t
      left.flatMap fun u =>
        let p := 10*t+u
        if t ≠ 0 && prime p then (sums k (left.erase u)).map (p+·) else []

theorem only_sum (s : Nat) : s ∈ sums 4 [1,2,3,4,5,6,7,9] ↔ s=190 := by
  have result : (sums 4 [1,2,3,4,5,6,7,9]).eraseDups = [190] := by decide
  rw [← List.mem_eraseDups, result]
  simp

end LV.NOL.Y2007.G9.P1
