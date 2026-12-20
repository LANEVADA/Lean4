module

public import Lean4Academy.Part01.Chapter01.Lesson02.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson02

def task (cost : Nat → Nat → Nat) : Prop :=
  ∀ p n : Nat, cost p n = p * n + 5

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson02
