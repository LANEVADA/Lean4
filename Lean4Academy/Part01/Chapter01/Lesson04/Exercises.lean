module

public import Lean4Academy.Part01.Chapter01.Lesson04.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson04

def task (transform : Nat → Nat) : Prop :=
  ∀ x : Nat, transform x = (x * 2) * 2

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson04
