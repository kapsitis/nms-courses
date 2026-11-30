import Std

namespace LV.AMO.Y2012.G9.P4

abbrev Digit := Fin 9 -- value + 1, i.e. 1 through 9
abbrev Block := Fin 3
abbrev Board := Block → Option Digit

-- Split the nine positions into three consecutive blocks of three. When Jānis
-- plays at ANY offset in a blank block, Pēteris copies his digit into the other
-- two offsets. After each round a block is therefore either blank or constant.
def reply (s : Board) (b : Block) (d : Digit) : Board :=
  fun i => if i = b then some d else s i

def blockValue : Option Digit → Nat
  | none => 0
  | some d => 111 * (d.val + 1)

def value (s : Board) : Nat :=
  1000000 * blockValue (s 0) + 1000 * blockValue (s 1) + blockValue (s 2)

theorem peter_wins (b₁ b₂ b₃ : Block) (x y z : Digit)
    (h₂ : (reply (fun _ => none) b₁ x) b₂ = none)
    (h₃ : (reply (reply (fun _ => none) b₁ x) b₂ y) b₃ = none) :
    let s := reply (reply (reply (fun _ => none) b₁ x) b₂ y) b₃ z
    (∀ i, s i ≠ none) ∧ 37 ∣ value s := by
  dsimp only
  constructor
  · intro i
    simp [reply] at *
    grind [Fin.ext]
  · have mult (d : Option Digit) : 37 ∣ blockValue d := by
      cases d with
      | none => exact ⟨0,rfl⟩
      | some n => exact ⟨3*(n.val+1), by simp [blockValue, ← Nat.mul_assoc]⟩
    have allBoards (s : Board) : 37 ∣ value s := by
      obtain ⟨a,ha⟩ := mult (s 0)
      obtain ⟨b,hb⟩ := mult (s 1)
      obtain ⟨c,hc⟩ := mult (s 2)
      exact ⟨1000000*a+1000*b+c, by unfold value; omega⟩
    exact allBoards _

end LV.AMO.Y2012.G9.P4
