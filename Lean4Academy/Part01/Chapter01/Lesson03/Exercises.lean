module

public import Lean4Academy.Part01.Chapter01.Lesson03.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson03

def task (change : Int → Int → Int) : Prop :=
  ∀ before after : Int, change before after = after - before

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson03
