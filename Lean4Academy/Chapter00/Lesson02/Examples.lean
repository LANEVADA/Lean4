module

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson02

theorem chain (a b c : Nat) (hab : a = b) (hbc : b = c) : a = c := by
  exact Eq.trans hab hbc

#check Eq.trans

#check chain
#print chain
#print axioms chain

end Lean4Academy.Chapter00.Lesson02
