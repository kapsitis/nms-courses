import Std

namespace LV.AMO.Y2023.G9.P5

def gap (a b : Nat) := (a-b) + (b-a)

-- Start at a, traverse xs, then close the circle at first.
def walk (first a : Nat) : List Nat → Nat
  | [] => gap a first
  | b :: xs => gap a b + walk first b xs

def circleSum : List Nat → Nat
  | [] => 0
  | a :: xs => walk a a xs

private theorem parity (first a : Nat) (xs : List Nat) :
    walk first a xs % 2 = (first+a) % 2 := by
  induction xs generalizing a with
  | nil => simp only [walk,gap]; omega
  | cons b xs ih =>
    have := ih b
    simp only [walk,gap]
    omega

def arrangement (xs : List Nat) := xs.Perm ((List.range 16).map (·+1))

theorem possible_100_and_impossible_123 :
    (∃ xs, arrangement xs ∧ circleSum xs = 100) ∧
    ¬ (∃ xs, arrangement xs ∧ circleSum xs = 123) := by
  constructor
  · exact ⟨[15,4,10,13,1,14,11,12,3,5,7,2,9,16,6,8], by unfold arrangement; decide,
      by decide⟩
  · rintro ⟨(_|⟨a,xs⟩), _, h⟩
    · contradiction
    · change walk a a xs = 123 at h
      have := parity a a xs
      omega

end LV.AMO.Y2023.G9.P5
