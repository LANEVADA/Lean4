module

public import Lean4Academy.Chapter00.Lesson05.Examples

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson05

def task : Prop := ∀ a b c : Nat, a = b → c = b → a = c

#check task
#print task
#print axioms task

end Lean4Academy.Chapter00.Lesson05
