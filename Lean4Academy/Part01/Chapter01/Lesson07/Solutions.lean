module

public import Lean4Academy.Part01.Chapter01.Lesson07.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson07

def combined (b : Nat) (c : Nat) : Nat :=
  Boxes.capacity b + Crates.capacity c

theorem solution : task combined := by
  intro b c
  rfl

#check combined
#print combined
#print axioms combined
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter01.Lesson07
