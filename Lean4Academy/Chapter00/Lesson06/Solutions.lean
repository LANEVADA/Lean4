module

public import Lean4Academy.Chapter00.Lesson06.Exercises

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson06

theorem solution : task := by
  intro a b h
  exact congrArg twice (congrArg twice h)

#check solution
#print solution
#print axioms solution

end Lean4Academy.Chapter00.Lesson06
