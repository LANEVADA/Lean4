module

public import Mathlib

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson04

theorem localZero (n : Nat) : n + 0 = n := by
  rfl

#check Nat.add_zero
#check Real.sqrt

#check localZero
#print localZero
#print axioms localZero

end Lean4Academy.Chapter00.Lesson04
