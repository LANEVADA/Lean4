module

public import Lean4Academy.Part01.Chapter02.Lesson08.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson08

open Lean4Academy.Part01.Chapter02.Lesson02

open Lean4Academy.Part01.Chapter02.Lesson03

def task (inspectTag : (b : Bool) → Payload b) : Prop :=
  ∀ b : Bool, inspectTag b = choose b

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson08
