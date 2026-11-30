import Std

namespace LV.VOL.Y2019.G10.P1

def Prime (n : Nat) := 2 ≤ n ∧ ∀ d : Fin n, 2 ≤ d.val → n%d.val ≠ 0
def Composite (n : Nat) := ∃ a b : Nat, 1 < a ∧ 1 < b ∧ n=a*b

theorem prime_plus_composite (n : Nat) (large : 100 < n) :
    ∃ p c, Prime p ∧ Composite c ∧ n=p+c := by
  have usePrime (p d : Nat) (hp : Prime p) (hd : 1 < d) (big : p+2*d ≤ n)
      (hm : (n-p)%d=0) : ∃ p c, Prime p ∧ Composite c ∧ n=p+c := by
    obtain ⟨b,hb⟩ := Nat.dvd_of_mod_eq_zero hm
    have enough : 1 < b := by
      by_cases h : b ≤ 1
      · have : b=0 ∨ b=1 := by omega
        rcases this with e|e <;> simp_all <;> omega
      · omega
    exact ⟨p,n-p,hp,⟨d,b,hd,enough,hb⟩,by omega⟩
  by_cases odd : n%2=1
  · exact usePrime 3 2 (by unfold Prime; decide) (by decide) (by omega) (by omega)
  · have cases : n%3=0 ∨ n%3=1 ∨ n%3=2 := by omega
    rcases cases with h|h|h
    · exact usePrime 3 3 (by unfold Prime; decide) (by decide) (by omega) (by omega)
    · exact usePrime 7 3 (by unfold Prime; decide) (by decide) (by omega) (by omega)
    · exact usePrime 2 3 (by unfold Prime; decide) (by decide) (by omega) (by omega)

end LV.VOL.Y2019.G10.P1
