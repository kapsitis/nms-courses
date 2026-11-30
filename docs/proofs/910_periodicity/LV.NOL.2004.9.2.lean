import Std

namespace LV.NOL.Y2004.G9.P2

def prime (n : Nat) : Bool := 2 ≤ n && (List.range n).all (fun d => d < 2 || n%d != 0)
def terms (x : Nat) := [x,x+2,x+4,x+6,x+8]

theorem maximum_four : (∀ x, (terms x).countP prime ≤ 4) ∧
    ∃ x, 0 < x ∧ (terms x).countP prime = 4 := by
  refine ⟨?_,3,by decide,by decide⟩
  intro x
  by_cases small : x ≤ 3
  · exact (show ∀ i : Fin 4, (terms i.val).countP prime ≤ 4 by decide) ⟨x,by omega⟩
  · have bad (n : Nat) (gt : 3 < n) (hm : n%3=0) : prime n ≠ true := by
      intro h
      simp [prime,List.all_eq_true] at h
      have := h.2 3 gt
      simp [hm] at this
    have found : ∃ n ∈ terms x, prime n ≠ true := by
      by_cases h : x%3=0
      · exact ⟨x,by simp [terms],bad x (by omega) h⟩
      · by_cases h' : x%3=1
        · exact ⟨x+2,by simp [terms],bad _ (by omega) (by omega)⟩
        · exact ⟨x+4,by simp [terms],bad _ (by omega) (by omega)⟩
    have le := List.countP_le_length (p := prime) (l := terms x)
    have ne : (terms x).countP prime ≠ (terms x).length := by
      obtain ⟨n,hn,hp⟩ := found
      exact fun he => hp (List.countP_eq_length.mp he n hn)
    change (terms x).countP prime ≤ 5 at le
    change (terms x).countP prime ≠ 5 at ne
    omega

end LV.NOL.Y2004.G9.P2
