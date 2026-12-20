module

public import Lean4Academy.Part01.Chapter01.Lesson05.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson05

def task (firstOr : Nat → Nat) : Prop :=
  firstOr 0 = 9 ∧ ∀ k : Nat, firstOr (Nat.succ k) = k

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson05
