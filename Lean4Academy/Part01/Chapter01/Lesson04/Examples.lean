module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson04

def applyTwice (f : Nat → Nat) (x : Nat) : Nat := f (f x)

def add (k : Nat) (x : Nat) : Nat := x + k

#check add 3
#eval applyTwice (fun n : Nat => n + 3) 4

theorem twoSteps (x : Nat) : applyTwice (add 3) x = (x + 3) + 3 := by
  rfl

#check applyTwice
#print applyTwice
#print axioms applyTwice
#check add
#print add
#print axioms add
#check twoSteps
#print twoSteps
#print axioms twoSteps

end Lean4Academy.Part01.Chapter01.Lesson04
