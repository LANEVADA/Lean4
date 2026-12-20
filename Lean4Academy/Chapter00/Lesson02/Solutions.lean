module

public import Lean4Academy.Chapter00.Lesson02.Exercises

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson02

theorem solution : task := by
  intro a b c d hab hbc hcd
  exact Eq.trans (Eq.trans hab hbc) hcd

#check solution
#print solution
#print axioms solution

end Lean4Academy.Chapter00.Lesson02
