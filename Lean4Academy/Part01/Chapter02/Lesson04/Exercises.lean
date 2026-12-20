module

public import Lean4Academy.Part01.Chapter02.Lesson04.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson04

open Lean4Academy.Part01.Chapter02.Lesson02

open Lean4Academy.Part01.Chapter02.Lesson03

def task (pack : ((b : Bool) → Payload b) → Bool → Sigma Payload) : Prop :=
  ∀ (f : (b : Bool) → Payload b) (b : Bool), pack f b = ⟨b, f b⟩

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson04
