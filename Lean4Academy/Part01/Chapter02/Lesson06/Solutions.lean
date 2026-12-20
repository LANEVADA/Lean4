module

public import Lean4Academy.Part01.Chapter02.Lesson06.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson06

universe u v

def reversePair (A : Type u) (B : Type v) : Type (max u v) := B × A

theorem solution : task.{u, v} reversePair := by
  intro A B
  rfl

#check reversePair
#print reversePair
#print axioms reversePair
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson06
