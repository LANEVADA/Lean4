module

public import Lean4Academy.Chapter00.Lesson06.Examples

@[expose] public section
namespace Lean4Academy.Chapter00
open Lesson06

def finalTask : Prop :=
  ∀ a b c : Nat, a = b → c = b → twice a = twice c

#check finalTask
#print finalTask
#print axioms finalTask

end Lean4Academy.Chapter00
