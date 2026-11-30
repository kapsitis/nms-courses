import Std

namespace LV.NOL.Y2023.G9.P1

def prime (n : Nat) : Bool := 2 ≤ n && (List.range n).all (fun d => d < 2 || n%d != 0)
def count (x : Nat) := [x,x+2,x+4,x+6,x+8].countP prime

theorem maximum : (∀ x, 0 < x → count x ≤ 4) ∧ count 3 = 4 := by
  refine ⟨?_,by decide⟩
  intro x _
  by_cases small : x < 4
  · exact (show ∀ i : Fin 4, count i.val ≤ 4 by decide) ⟨x,small⟩
  · have composite (n : Nat) (gt : 3 < n) (hm : n%3=0) : prime n = false := by
      apply Bool.eq_false_iff.mpr
      intro h
      simp [prime,List.all_eq_true] at h
      have := h.2 3 gt
      simp [hm] at this
    have r : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
    have bad : prime x=false ∨ prime (x+2)=false ∨ prime (x+4)=false := by
      rcases r with h|h|h
      · exact Or.inl (composite _ (by omega) h)
      · exact Or.inr (Or.inl (composite _ (by omega) (by omega)))
      · exact Or.inr (Or.inr (composite _ (by omega) (by omega)))
    simp only [count,List.countP_cons,List.countP_nil]
    grind

end LV.NOL.Y2023.G9.P1
