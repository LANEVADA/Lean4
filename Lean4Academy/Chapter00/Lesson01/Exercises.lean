module

public import Lean4Academy.Chapter00.Lesson01.Examples

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson01

def task : Prop := ∀ n : Nat, (n + 0) + 0 = n

#check task
#print task
#print axioms task

end Lean4Academy.Chapter00.Lesson01
