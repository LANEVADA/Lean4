module

public import Lean4Academy.Chapter00.Lesson06.Examples

@[expose] public section
namespace Lean4Academy.Chapter00
open Lesson06

def finalTask : Prop :=
  ∀ a b c : Nat, a = b → c = b → twice a = twice c

def packingSpec (pack : Nat → Nat) : Prop :=
  ∀ n : Nat, pack n = (n + n) + 1

#check packingSpec
#print packingSpec
#print axioms packingSpec
#check finalTask
#print finalTask
#print axioms finalTask

end Lean4Academy.Chapter00
