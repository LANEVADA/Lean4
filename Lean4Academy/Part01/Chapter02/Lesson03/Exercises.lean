module

public import Lean4Academy.Part01.Chapter02.Lesson03.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson03

open Lean4Academy.Part01.Chapter02.Lesson02

def task (pick : (b : Bool) → Payload b) : Prop :=
  pick false = (2 : Nat) ∧ pick true = false

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson03
