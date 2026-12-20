module

public import Lean4Academy.Part01.Chapter02.Lesson01.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson01

def swap (f : Nat → Bool → Nat) (b : Bool) (n : Nat) : Nat := f n b

theorem solution : task swap := by
  intro f b n
  rfl

#check swap
#print swap
#print axioms swap
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson01
