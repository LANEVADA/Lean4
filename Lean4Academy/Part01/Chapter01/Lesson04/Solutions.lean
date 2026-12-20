module

public import Lean4Academy.Part01.Chapter01.Lesson04.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson04

def transform (x : Nat) : Nat :=
  applyTwice (fun n : Nat => n * 2) x

theorem solution : task transform := by
  intro x
  rfl

#check transform
#print transform
#print axioms transform
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter01.Lesson04
