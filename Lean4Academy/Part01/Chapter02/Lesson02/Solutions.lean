module

public import Lean4Academy.Part01.Chapter02.Lesson02.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson02

def reversed (b : Bool) : Type :=
  match b with
  | false => Bool
  | true => Nat

theorem solution : task reversed := ⟨rfl, rfl⟩

#check reversed
#print reversed
#print axioms reversed
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson02
