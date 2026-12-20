module

public import Lean4Academy.Part01.Chapter02.Lesson04.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson04

open Lean4Academy.Part01.Chapter02.Lesson02

open Lean4Academy.Part01.Chapter02.Lesson03

def pack (f : (b : Bool) → Payload b) (b : Bool) : Sigma Payload :=
  ⟨b, f b⟩

theorem solution : task pack := by
  intro f b
  rfl

#check pack
#print pack
#print axioms pack
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson04
