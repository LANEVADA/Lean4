module

public import Lean4Academy.Part01.Chapter01.Lesson03.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson03

def change (before : Int) (after : Int) : Int := after - before

theorem solution : task change := by
  intro before after
  rfl

#check change
#print change
#print axioms change
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter01.Lesson03
