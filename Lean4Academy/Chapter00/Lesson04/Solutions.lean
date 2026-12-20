module

public import Lean4Academy.Chapter00.Lesson04.Exercises

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson04

theorem solution : task := by
  intro n
  exact localZero n

#check solution
#print solution
#print axioms solution

end Lean4Academy.Chapter00.Lesson04
