module

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson05

theorem reverseStep (x y : Nat) (h : x = y) : y = x := by
  exact Eq.symm h

#check reverseStep
#print reverseStep
#print axioms reverseStep

end Lean4Academy.Chapter00.Lesson05
