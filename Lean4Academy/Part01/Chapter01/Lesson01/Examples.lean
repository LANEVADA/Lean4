module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson01

#check (2 + 3 * 4 : Nat)
#eval (2 + 3 * 4 : Nat)
#eval ((2 + 3) * 4 : Nat)

example : (2 + 3 * 4 : Nat) = 14 := by
  rfl

theorem grouped : ((2 + 3) * 4 : Nat) = 20 := by
  rfl

#check grouped
#print grouped
#print axioms grouped

end Lean4Academy.Part01.Chapter01.Lesson01
