module

public import Lean4Academy.Chapter00.Lesson02.Examples

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson02

def task : Prop := ∀ a b c d : Nat, a = b → b = c → c = d → a = d

#check task
#print task
#print axioms task

end Lean4Academy.Chapter00.Lesson02
