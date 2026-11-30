import Std

namespace LV.AMO.Y2012.G9.P3

def Prime (n : Nat) : Prop :=
  2 ≤ n ∧ ∀ d : Fin n, 2 ≤ d.val → n % d.val ≠ 0

private theorem parity (h : Prime n) : n = 2 ∨ n % 2 ≠ 0 := by
  by_cases hn : n = 2
  · exact Or.inl hn
  · have := h.1
    exact Or.inr (h.2 ⟨2, by omega⟩ (Nat.le_refl 2))

-- The two hypotheses are precisely Vieta's sum and product for the monic quadratic.
theorem constant_term (p q : Nat) (a : Int) (hp : Prime p) (hq : Prime q)
    (hs : p*p + q = 507) (ha : a = ↑(p*p*q)) : a = 2012 := by
  have small : p < 23 := by
    by_cases h : 23 ≤ p
    · have := Nat.mul_le_mul h h
      omega
    · omega
  have check : ∀ i : Fin 23, (i.val = 2 ∨ i.val % 2 ≠ 0) →
      (507-i.val*i.val = 2 ∨ (507-i.val*i.val) % 2 ≠ 0) →
      i.val*i.val*(507-i.val*i.val) = 2012 := by decide
  have eq : 507-p*p = q := by omega
  have result := check ⟨p,small⟩ (parity hp)
  simp only [eq] at result
  rw [ha, result (parity hq)]
  rfl

theorem from_quadratic (p q : Nat) (a : Int) (hp : Prime p) (hq : Prime q)
    (roots : ∀ x : Int, x^2-507*x+a = (x-↑(p*p))*(x-↑q)) : a = 2012 := by
  have h₀ := roots 0
  have h₁ := roots 1
  apply constant_term p q a hp hq
  · have sum : (↑(p*p) : Int) + ↑q = 507 := by grind
    omega
  · grind

end LV.AMO.Y2012.G9.P3
