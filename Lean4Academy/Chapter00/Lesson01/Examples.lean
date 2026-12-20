module

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson01

#eval (7 : Nat) + 0

theorem rightZero (n : Nat) : n + 0 = n := by
  rfl

#check rightZero 7

#check rightZero
#print rightZero
#print axioms rightZero

end Lean4Academy.Chapter00.Lesson01
