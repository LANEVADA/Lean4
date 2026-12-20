module

public import Lean4Academy.Part01.Chapter01.Lesson08.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson08

def pass (flag : Bool) : Bool := keep flag

theorem solution : task pass := by
  intro flag
  rfl

#check pass
#print pass
#print axioms pass
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter01.Lesson08
