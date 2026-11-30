import Std

namespace LV.AMO.Y2014.G10.P4

def prime (n : Nat) : Bool :=
  2 ≤ n && (List.range n).all (fun d => d < 2 || n % d != 0)

def pairs : List Nat → Nat
  | [] => 0
  | x :: xs => (xs.countP (fun y => prime (x+y))) + pairs xs

private theorem cross (xs : List Nat) (x : Nat) (hx : 0 < x)
    (pos : ∀ y ∈ xs, 0 < y) (fresh : x ∉ xs) :
    xs.countP (fun y => prime (x+y)) ≤ xs.countP (fun y => x%2 != y%2) := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := pos y (by simp)
    have ne : x ≠ y := by grind
    have step := ih (by grind) (by grind)
    have parity : prime (x+y) = true → x%2 ≠ y%2 := by
      intro h
      simp [prime, List.all_eq_true] at h
      have hd := h.2 2 (by omega)
      simp at hd
      omega
    simp only [List.countP_cons]
    split <;> split <;> grind

private def ev (xs : List Nat) := xs.countP (fun x => x%2 == 0)
private def od (xs : List Nat) := xs.countP (fun x => x%2 != 0)

private theorem bound (xs : List Nat) (nd : xs.Nodup) (pos : ∀ y ∈ xs, 0 < y) :
    pairs xs ≤ ev xs * od xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    obtain ⟨fresh,nd'⟩ := List.nodup_cons.mp nd
    have pos' : ∀ y ∈ xs, 0 < y := by grind
    have prev := ih nd' pos'
    have step := cross xs x (pos x (by simp)) pos' fresh
    by_cases h : x%2=0
    · simpa [pairs, ev, od, List.countP_cons, h, Nat.add_mul, bne_comm, Nat.add_comm] using Nat.add_le_add step prev
    · have eq : (fun y : Nat => x%2 != y%2) = (fun y : Nat => y%2 == 0) := by
        funext y; by_cases hy : y%2=0 <;> have : x%2=1 := by omega
        · simp [hy,this]
        · have : y%2=1 := by omega
          simp_all
      rw [eq] at step
      have hx : x%2=1 := by omega
      simpa [pairs, ev, od, List.countP_cons, hx, Nat.mul_add, Nat.add_comm] using Nat.add_le_add step prev

theorem maximum_twelve :
    (∀ xs : List Nat, xs.length = 7 → xs.Nodup → (∀ y ∈ xs, 0 < y) → pairs xs ≤ 12) ∧
    ∃ xs : List Nat, xs.length = 7 ∧ xs.Nodup ∧ (∀ y ∈ xs, 0 < y) ∧ pairs xs = 12 := by
  constructor
  · intro xs len nd pos
    have total (l : List Nat) : ev l + od l = l.length := by
      induction l with
      | nil => rfl
      | cons x xs ih => by_cases h : x%2=0 <;> simp_all [ev,od] <;> omega
    have := total xs
    have check : ∀ i : Fin 8, i.val*(7-i.val) ≤ 12 := by decide
    have h := check ⟨ev xs,by omega⟩
    have eq : 7-ev xs = od xs := by omega
    rw [eq] at h
    exact Nat.le_trans (bound xs nd pos) h
  · exact ⟨[2,4,8,3,9,15,39], by decide, by decide, by decide, by decide⟩

end LV.AMO.Y2014.G10.P4
