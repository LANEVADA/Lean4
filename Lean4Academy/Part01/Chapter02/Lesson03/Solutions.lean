module

public import Lean4Academy.Part01.Chapter02.Lesson03.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson03

open Lean4Academy.Part01.Chapter02.Lesson02

def pick (b : Bool) : Payload b :=
  match b with
  | false => (2 : Nat)
  | true => false

theorem solution : task pick := ⟨rfl, rfl⟩

#check pick
#print pick
#print axioms pick
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson03
