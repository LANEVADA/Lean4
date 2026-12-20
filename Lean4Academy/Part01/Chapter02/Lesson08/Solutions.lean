module

public import Lean4Academy.Part01.Chapter02.Lesson08.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson08

open Lean4Academy.Part01.Chapter02.Lesson02

open Lean4Academy.Part01.Chapter02.Lesson03

def inspectTag (b : Bool) : Payload b :=
  specialize (B := Payload) choose b

theorem solution : task inspectTag := by
  intro b
  rfl

#check inspectTag
#print inspectTag
#print axioms inspectTag
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson08
