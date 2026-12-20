module

public import Lean4Academy.Part01.Chapter01.Lesson08.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson08

def task (pass : Bool → Bool) : Prop :=
  ∀ flag : Bool, pass flag = flag

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson08
