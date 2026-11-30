import Std

namespace LV.VOL.Y2017.G10.P2

def readDigits (initial : Nat) (ds : List Nat) :=
  ds.foldl (fun n d => 10*n+d) initial

def Prime (n : Nat) := 2 ≤ n ∧ ∀ d, 2 ≤ d → d < n → n % d ≠ 0

-- Four distinct occurrences can be set aside; other occurrences (even of
-- those same digits) remain in the prefix.
def fourDistinct (ds : List Nat) := ∃ pre tail : List Nat,
  ds.Perm (pre ++ tail) ∧ tail.length = 4 ∧ tail.Nodup

private theorem lower (ds : List Nat) (n : Nat) : n ≤ readDigits n ds := by
  induction ds generalizing n with
  | nil => exact Nat.le_refl _
  | cons d ds ih => exact Nat.le_trans (by omega : n ≤ 10*n+d) (ih _)

private theorem moveLast {ds : List Nat} (hd : d ∈ ds) :
    ds.Perm (ds.erase d ++ [d]) :=
  (List.perm_cons_erase hd).trans (List.perm_append_comm (l₁ := [d]))

private def suffix (r : Nat) : List Nat :=
  match r with
  | 0 => [1,3,7,9] | 1 => [1,7,3,9] | 2 => [1,9,7,3]
  | 3 => [3,7,1,9] | 4 => [1,9,3,7] | 5 => [1,7,9,3] | _ => [1,3,9,7]

private theorem sevens (n : Nat) :
    [1,3,7,9].Perm (suffix (n%7)) ∧
    7 < readDigits n (suffix (n%7)) ∧ readDigits n (suffix (n%7)) % 7 = 0 := by
  have r : n%7=0 ∨ n%7=1 ∨ n%7=2 ∨ n%7=3 ∨ n%7=4 ∨ n%7=5 ∨ n%7=6 := by omega
  rcases r with h|h|h|h|h|h|h <;> rw [h] <;> refine ⟨by decide, ?_, ?_⟩ <;>
    simp [suffix,readDigits] <;> omega

theorem rearrange (first : Nat) (rest : List Nat) (leading : 0 < first)
    (digits : ∀ d ∈ first::rest, d < 10) (four : fourDistinct (first::rest))
    (hp : Prime (readDigits 0 (first::rest))) :
    ∃ ds : List Nat, (first::rest).Perm ds ∧ ds.head? ≠ some 0 ∧
      ds ≠ first::rest ∧ ¬ Prime (readDigits 0 ds) := by
  suffices existsBad : ∃ ds : List Nat, (first::rest).Perm ds ∧ ds.head? ≠ some 0 ∧
      ¬ Prime (readDigits 0 ds) by
    obtain ⟨ds,hp',hh,hn⟩ := existsBad
    exact ⟨ds,hp',hh,fun eq => hn (eq ▸ hp),hn⟩
  by_cases zero : 0 ∈ rest
  · refine ⟨first :: (rest.erase 0 ++ [0]), (moveLast zero).cons first, by simp; omega, ?_⟩
    have ge := lower (rest.erase 0) first
    intro p
    simp only [readDigits,List.foldl_cons,List.foldl_append,List.foldl_nil,Nat.mul_zero,Nat.zero_add] at p
    change Prime (10*readDigits first (rest.erase 0)+0) at p
    exact p.2 2 (by decide) (by omega) (by omega)
  have nz : 0 ∉ first::rest := by simp [zero]; omega
  have leadingOf {ds : List Nat} (p : (first::rest).Perm ds) : ds.head? ≠ some 0 := by
    have no := fun h => nz (p.mem_iff.mpr h)
    cases ds <;> simp_all <;> omega
  obtain ⟨pre,tail,perm,len,nd⟩ := four
  by_cases easy : ∃ d ∈ tail, d%2=0 ∨ d=5
  · obtain ⟨d,hd,good⟩ := easy
    let front := pre ++ tail.erase d
    have p : (first::rest).Perm (front ++ [d]) := by
      simpa [front,List.append_assoc] using perm.trans ((moveLast hd).append_left pre)
    have nonempty : front ≠ [] := by
      have size := (moveLast hd).length_eq
      simp [front] at *; grind
    have positive : 0 < readDigits 0 front := by
      cases eq : front with
      | nil => contradiction
      | cons a xs =>
        have mem : a ∈ front ++ [d] := by simp [eq]
        have ne : a ≠ 0 := by intro h; exact nz (h ▸ p.mem_iff.mpr mem)
        simpa [readDigits] using Nat.lt_of_lt_of_le (by omega : 0<a) (lower xs a)
    refine ⟨_,p,leadingOf p,?_⟩
    intro prime
    simp only [readDigits,List.foldl_append,List.foldl_cons,List.foldl_nil] at prime
    change Prime (10*readDigits 0 front+d) at prime
    rcases good with h|h
    · exact prime.2 2 (by decide) (by omega) (by omega)
    · exact prime.2 5 (by decide) (by omega) (by omega)
  · have sub : ∀ d ∈ tail, d=1 ∨ d=3 ∨ d=7 ∨ d=9 := by
      intro d hd
      have small := digits d (perm.mem_iff.mpr (List.mem_append_right _ hd))
      have bad : ¬ (d%2=0 ∨ d=5) := fun h => easy ⟨d,hd,h⟩
      omega
    have all : tail.Perm [1,3,7,9] := by
      apply (List.perm_ext_iff_of_nodup nd (by decide)).mpr
      intro d
      constructor
      · intro hd; simpa using sub d hd
      · intro hd
        apply Classical.byContradiction
        intro absent
        have inc : tail ⊆ [1,3,7,9].erase d := by
          intro v hv
          apply (List.mem_erase_of_ne (show v ≠ d by grind)).mpr
          simpa using sub v hv
        have le := nd.length_le_of_subset inc
        rw [List.length_erase_of_mem hd] at le
        simp_all
    obtain ⟨sp,large,div⟩ := sevens (readDigits 0 pre)
    have p := perm.trans ((all.trans sp).append_left pre)
    refine ⟨_,p,leadingOf p,?_⟩
    intro prime
    simp only [readDigits,List.foldl_append] at prime
    exact prime.2 7 (by decide) large div

end LV.VOL.Y2017.G10.P2
