import Std

namespace LV.NOL.Y2015.G10.P4

def power (x : Int) := ∃ b : Int, ∃ k : Nat, 1 < k ∧ x = b^k

private theorem not_two (h : power x) : x%4 ≠ 2 := by
  obtain ⟨b,k,hk,rfl⟩ := h
  by_cases even : b%2=0
  · obtain ⟨q,hq⟩ : ∃ q, b=2*q := ⟨b/2, by omega⟩
    obtain ⟨j,rfl⟩ : ∃ j, k=j+2 := ⟨k-2, by omega⟩
    have eq : b^(j+2) = 4*(b^j*q*q) := by grind [Int.pow_succ]
    omega
  · have odd (j : Nat) : b^j%2=1 := by
      induction j with
      | zero => simp
      | succ j ih => rw [Int.pow_succ,Int.mul_emod,ih,show b%2=1 by omega]; decide
    have := odd k; omega

theorem answers :
    (∃ x : Int, power x ∧ power (x+23) ∧ power (x+45) ∧ power (x+121)) ∧
    ¬ (∃ x : Int, power x ∧ power (x+23) ∧ power (x+46) ∧ power (x+121)) := by
  constructor
  · exact ⟨4, ⟨2,2,by decide,rfl⟩, ⟨3,3,by decide,rfl⟩,
      ⟨7,2,by decide,rfl⟩, ⟨5,3,by decide,rfl⟩⟩
  · rintro ⟨x,a,b,c,d⟩
    have := not_two a; have := not_two b; have := not_two c; have := not_two d
    omega

end LV.NOL.Y2015.G10.P4
