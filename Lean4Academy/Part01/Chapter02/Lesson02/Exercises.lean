module

public import Lean4Academy.Part01.Chapter02.Lesson02.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson02

def task (F : Bool → Type) : Prop :=
  F false = Bool ∧ F true = Nat

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson02
