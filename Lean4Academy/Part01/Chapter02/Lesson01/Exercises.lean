module

public import Lean4Academy.Part01.Chapter02.Lesson01.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson01

def task (swap : (Nat → Bool → Nat) → Bool → Nat → Nat) : Prop :=
  ∀ (f : Nat → Bool → Nat) (b : Bool) (n : Nat), swap f b n = f n b

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson01
