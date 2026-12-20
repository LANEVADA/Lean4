module

public import Lean4Academy.Part01.Chapter02.Lesson06.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson06

universe u v

def task (F : Type u → Type v → Type (max u v)) : Prop :=
  ∀ (A : Type u) (B : Type v), F A B = (B × A)

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson06
