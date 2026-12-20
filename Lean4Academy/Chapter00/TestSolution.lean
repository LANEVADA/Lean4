module

import Lean4Academy.Chapter00.Test

namespace Lean4Academy.Chapter00
open Lesson06

theorem finalSolution : finalTask := by
  intro a b c hab hcb
  have hac : a = c := Eq.trans hab (Eq.symm hcb)
  exact congrArg twice hac

def packWithSpare (n : Nat) : Nat := twice n + 1

theorem packingSolution : packingSpec packWithSpare := by
  intro n
  rfl

#check packWithSpare
#print packWithSpare
#print axioms packWithSpare
#check packingSolution
#print packingSolution
#print axioms packingSolution
#check finalSolution
#print finalSolution
#print axioms finalSolution

end Lean4Academy.Chapter00
