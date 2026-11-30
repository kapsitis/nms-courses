import Std

namespace LV.AMO.Y2005.G9.P1

def allowed (n : Nat) := ∀ j : Nat, n / 10^j % 10 ≤ 2

theorem smallest : (0 < 1222200 ∧ 225 ∣ 1222200 ∧ allowed 1222200) ∧
    ∀ n, 0 < n → 225 ∣ n → allowed n → 1222200 ≤ n := by
  constructor
  · refine ⟨by decide, by decide, ?_⟩
    intro j
    by_cases h : j < 7
    · exact (show ∀ i : Fin 7, 1222200 / 10^i.val % 10 ≤ 2 by decide) ⟨j,h⟩
    · have := Nat.pow_le_pow_right (by decide : 0 < 10) (show 7 ≤ j by omega)
      rw [Nat.div_eq_of_lt (by omega)]
      decide
  · intro n pos divs digits
    by_cases h : n < 1222200
    · let d (i : Nat) : Fin 3 := ⟨n / 10^i % 10, by have := digits i; omega⟩
      let value (a b c d e f g : Fin 3) :=
        1000000*a.val+100000*b.val+10000*c.val+1000*d.val+100*e.val+10*f.val+g.val
      have check : ∀ a b c d e f g : Fin 3,
          let v := value a b c d e f g
          0 < v → 225 ∣ v → 1222200 ≤ v := by decide +revert
      have eq : value (d 6) (d 5) (d 4) (d 3) (d 2) (d 1) (d 0) = n := by
        dsimp [value,d]
        simp only [Nat.mod_eq_sub_div_mul, Nat.div_div_eq_div_mul, Nat.div_one]
        omega
      have t := check (d 6) (d 5) (d 4) (d 3) (d 2) (d 1) (d 0)
      dsimp only at t
      rw [eq] at t
      exact t pos divs
    · omega

end LV.AMO.Y2005.G9.P1
