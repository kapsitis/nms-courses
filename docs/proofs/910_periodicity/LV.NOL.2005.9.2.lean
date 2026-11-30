import Std

namespace LV.NOL.Y2005.G9.P2

def prime (n : Nat) : Bool := 2 ≤ n && (List.range n).all (fun d => d < 2 || n%d != 0)
def digits := [1,2,3,4,5,6,7,9]
def valid (ts us : List Nat) := ts.length=4 ∧ us.length=4 ∧
  (ts++us).Perm digits ∧ (ts.zip us).all (fun (t,u) => prime (10*t+u))

theorem only_sum (s : Nat) : (∃ ts us, valid ts us ∧ s=10*ts.sum+us.sum) ↔ s=190 := by
  constructor
  · rintro ⟨ts,us,⟨lt,lu,perm,pr⟩,rfl⟩
    let unit (d : Nat) := [1,3,7,9].contains d
    have test : ∀ t ∈ digits, ∀ u ∈ digits, prime (10*t+u) → unit u := by decide
    have units : us.filter unit = us := by
      apply List.filter_eq_self.mpr
      intro u hu
      obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hu
      subst u
      have ht : i < ts.length := by omega
      have pair : (ts[i],us[i]) ∈ ts.zip us := List.mem_iff_getElem.mpr
        ⟨i,by simp [List.length_zip]; omega,by simp⟩
      exact test _ (perm.mem_iff.mp (List.mem_append_left _ (List.getElem_mem ht)))
        _ (perm.mem_iff.mp (List.mem_append_right _ (List.getElem_mem hi))) (List.all_eq_true.mp pr _ pair)
    have filtered := perm.filter unit
    rw [List.filter_append,units] at filtered
    change (ts.filter unit ++ us).Perm [1,3,7,9] at filtered
    have len := filtered.length_eq
    rw [List.length_append, lu] at len
    have empty : ts.filter unit = [] := List.length_eq_zero_iff.mp (by change (ts.filter unit).length + 4 = 4 at len; omega)
    rw [empty,List.nil_append] at filtered
    have uSum : us.sum=20 := filtered.sum_nat
    have both := perm.sum_nat
    rw [List.sum_append_nat] at both
    change ts.sum+us.sum=37 at both
    omega
  · rintro rfl
    exact ⟨[4,2,6,5],[1,3,7,9],by unfold valid; decide,by decide⟩

end LV.NOL.Y2005.G9.P2
