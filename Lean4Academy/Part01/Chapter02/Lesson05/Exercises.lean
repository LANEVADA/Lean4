module

public import Lean4Academy.Part01.Chapter02.Lesson05.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson05

def task (ticks : Steps → Nat) : Prop :=
  ∀ s : Steps, ticks s = length s + 1

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson05
