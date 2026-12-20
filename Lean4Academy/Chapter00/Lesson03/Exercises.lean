module

public import Lean4Academy.Chapter00.Lesson03.Examples

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson03

def task : Prop := ∀ n : Nat, next (next n) = (n + 1) + 1

#check task
#print task
#print axioms task

end Lean4Academy.Chapter00.Lesson03
