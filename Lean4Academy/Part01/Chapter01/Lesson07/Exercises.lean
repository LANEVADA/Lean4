module

public import Lean4Academy.Part01.Chapter01.Lesson07.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson07

def task (combined : Nat → Nat → Nat) : Prop :=
  ∀ b c : Nat, combined b c = Boxes.capacity b + Crates.capacity c

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson07
