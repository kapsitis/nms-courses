import Std

namespace LV.NOL.Y2015.G9.P4

structure Row where
  a : Nat
  b : Nat
  c : Nat
  d : Nat

def Row.total (r : Row) := r.a+r.b+r.c+r.d
def Row.cells (r : Row) := [r.a,r.b,r.c,r.d]

-- Clearing denominators: row sum / 4 = column sum / 3.
def balanced (r s t : Row) :=
  r.total = s.total ∧ s.total = t.total ∧
  3*r.total = 4*(r.a+s.a+t.a) ∧ 3*r.total = 4*(r.b+s.b+t.b) ∧
  3*r.total = 4*(r.c+s.c+t.c) ∧ 3*r.total = 4*(r.d+s.d+t.d)

def fills (k : Nat) (r s t : Row) :=
  (k :: r.cells ++ s.cells ++ t.cells).Perm ((List.range 13).map (·+1))

theorem erased_iff_seven (k : Nat) : (∃ r s t, fills k r s t ∧ balanced r s t) ↔ k = 7 := by
  constructor
  · rintro ⟨r,s,t,h,hb⟩
    have sum := List.Perm.sum_nat h
    change k+(r.a+(r.b+(r.c+(r.d+(s.a+(s.b+(s.c+(s.d+(t.a+(t.b+(t.c+(t.d+0)))))))))))) = 91 at sum
    obtain ⟨h₁,h₂,h₃,_⟩ := hb
    have mem := h.mem_iff.mp (List.mem_cons_self ..)
    have bound : k ≤ 13 := by
      have : ∀ i ∈ (List.range 13).map (·+1), i ≤ 13 := by decide
      exact this _ mem
    unfold Row.total at h₁ h₂ h₃
    omega
  · rintro rfl
    exact ⟨⟨1,4,10,13⟩,⟨11,12,3,2⟩,⟨9,5,8,6⟩, by unfold fills; decide, by unfold balanced; decide⟩

end LV.NOL.Y2015.G9.P4
