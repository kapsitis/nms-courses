import Std

namespace LV.NOL.Y2012.G9.P5

-- Peel both ends off an interval whose first and last entries sum to n.
private theorem interval (n : Nat) (hn : 3 ≤ n) (k a : Nat) (symm : 2*a+k=n+1) :
    n ∣ ((List.range' a k).filter (fun x => x.gcd n == 1)).sum := by
  induction k using Nat.strongRecOn generalizing a with
  | ind k ih =>
    match k with
    | 0 => simp
    | 1 =>
      have e : n=a+a := by omega
      have mid : a.gcd n ≠ 1 := by rw [e,Nat.gcd_self_add_right,Nat.gcd_self]; omega
      simp [List.range'_succ,mid]
    | k+2 =>
      let b := a+1+k
      have e : n=a+b := by dsimp [b]; omega
      have same : a.gcd n = b.gcd n := by rw [e,Nat.gcd_self_add_right,Nat.gcd_add_self_right,Nat.gcd_comm]
      have inside := ih k (by omega) (a+1) (by omega)
      rw [List.range'_succ, List.range'_concat]
      change n ∣ ((a :: (List.range' (a+1) k ++ [a+1+1*k])).filter _).sum
      by_cases good : a.gcd n = 1
      · have hb : b.gcd n = 1 := same ▸ good
        simp [List.filter_append, good, b, hb] at *
        obtain ⟨q,hq⟩ := inside
        exact ⟨q+1,by rw [Nat.mul_add]; omega⟩
      · have hb : b.gcd n ≠ 1 := same ▸ good
        simpa [List.filter_append,good,b,hb] using inside

theorem sum_coprimes (n : Nat) (hn : 3 ≤ n) :
    n ∣ ((List.range' 1 (n-1)).filter (fun x => x.gcd n == 1)).sum :=
  interval n hn (n-1) 1 (by omega)

end LV.NOL.Y2012.G9.P5
