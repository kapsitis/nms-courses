import Std

namespace LV.AMO.Y2024.G9.P3

inductive Reach : Int → Int → Int → Prop where
  | start : Reach 11 12 13
  | first : Reach a b c → Reach (2*(b+c)-a) b c
  | second : Reach a b c → Reach a (2*(a+c)-b) c
  | third : Reach a b c → Reach a b (2*(a+b)-c)

theorem even_total (h : Reach a b c) : (a+b+c)%2 = 0 := by
  induction h <;> omega

-- All orderings of the target have the same (odd) total.
theorem target_impossible (h : Reach a b c) : a+b+c ≠ 20+24+25 := by
  have := even_total h
  omega

end LV.AMO.Y2024.G9.P3
