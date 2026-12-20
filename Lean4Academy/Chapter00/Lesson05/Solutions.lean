module

public import Lean4Academy.Chapter00.Lesson05.Exercises

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson05

theorem solution : task := by
  intro a b c hab hcb
  exact Eq.trans hab (Eq.symm hcb)

#check solution
#print solution
#print axioms solution

end Lean4Academy.Chapter00.Lesson05
