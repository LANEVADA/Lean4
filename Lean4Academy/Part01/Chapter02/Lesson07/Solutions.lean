module

public import Lean4Academy.Part01.Chapter02.Lesson07.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson07

universe u

def iterateTwo (A : Type u) (f : A → A) (x : A) : A := pipe f f x

theorem solution : task.{u} iterateTwo := by
  intro A f x
  rfl

#check iterateTwo
#print iterateTwo
#print axioms iterateTwo
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson07
