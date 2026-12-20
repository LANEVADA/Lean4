module

public import Lean4Academy.Part01.Chapter01.Lesson01.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson01

def task : Prop := (8 + 2 * 3 : Nat) = 14

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson01
