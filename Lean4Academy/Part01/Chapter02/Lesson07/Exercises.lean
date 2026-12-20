module

public import Lean4Academy.Part01.Chapter02.Lesson07.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson07

universe u

def task (iterateTwo : (A : Type u) → (A → A) → A → A) : Prop :=
  ∀ (A : Type u) (f : A → A) (x : A), iterateTwo A f x = f (f x)

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter02.Lesson07
