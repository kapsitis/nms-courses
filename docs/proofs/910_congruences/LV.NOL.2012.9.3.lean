import Std

namespace LV.NOL.Y2012.G9.P3

def canGroup (n : Nat) := ∃ a b c : Nat, 0 < a+b+c ∧ n = 5*a+6*b+7*c

theorem classification (n : Nat) : canGroup n ↔ (5 ≤ n ∧ n ≤ 7) ∨ 10 ≤ n := by
  constructor
  · rintro ⟨a,b,c,h,e⟩
    by_cases ha : a = 0 <;> by_cases hb : b = 0 <;> by_cases hc : c = 0 <;> omega
  · intro h
    have base : ∀ k : Fin 15, ((5 ≤ k.val ∧ k.val ≤ 7) ∨ 10 ≤ k.val) →
        ∃ a b c : Fin 3, 0 < a.val+b.val+c.val ∧ k.val=5*a.val+6*b.val+7*c.val := by decide
    induction n using Nat.strongRecOn with
    | ind n ih =>
      by_cases small : n < 15
      · obtain ⟨a,b,c,hp,he⟩ := base ⟨n,small⟩ h
        exact ⟨a,b,c,hp,he⟩
      · obtain ⟨a,b,c,hp,he⟩ := ih (n-5) (by omega) (by omega)
        exact ⟨a+1,b,c,by omega,by omega⟩

end LV.NOL.Y2012.G9.P3
