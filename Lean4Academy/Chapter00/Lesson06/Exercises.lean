module

public import Lean4Academy.Chapter00.Lesson06.Examples

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson06

def task : Prop := ∀ a b : Nat, a = b → twice (twice a) = twice (twice b)

#check task
#print task
#print axioms task

end Lean4Academy.Chapter00.Lesson06
