module

public import Lean4Academy.Part01.Chapter01.Lesson02.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson02

def cost (p : Nat) (n : Nat) : Nat := p * n + 5

theorem solution : task cost := by
  intro p n
  rfl

#check cost
#print cost
#print axioms cost
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter01.Lesson02
