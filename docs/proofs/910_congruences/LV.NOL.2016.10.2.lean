import Std

namespace LV.NOL.Y2016.G10.P2

-- Equal residues give a divisible difference (in either order);
-- opposite residues give a divisible sum.
def matchPair (a b : Nat) := a%5 = b%5 ∨ (a+b)%5=0

theorem two_squares (a b c : Nat) :
    matchPair (a^2) (b^2) ∨ matchPair (a^2) (c^2) ∨ matchPair (b^2) (c^2) := by
  have check : ∀ x y z : Fin 5,
      (x.val^2%5=y.val^2%5 ∨ (x.val^2%5+y.val^2%5)%5=0) ∨
      (x.val^2%5=z.val^2%5 ∨ (x.val^2%5+z.val^2%5)%5=0) ∨
      (y.val^2%5=z.val^2%5 ∨ (y.val^2%5+z.val^2%5)%5=0) := by decide
  have t := check ⟨a%5,by omega⟩ ⟨b%5,by omega⟩ ⟨c%5,by omega⟩
  simpa only [← Nat.pow_mod, ← Nat.add_mod, matchPair] using t

end LV.NOL.Y2016.G10.P2
