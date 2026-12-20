module

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson06

def twice (n : Nat) : Nat := n + n

#eval twice 3

theorem twiceZero : twice 0 = 0 := by
  rfl

theorem twiceEqual (a b : Nat) (h : a = b) : twice a = twice b := by
  exact congrArg twice h

theorem twiceSpec (n : Nat) : twice n = n + n := by
  rfl

#check twiceSpec
#print twiceSpec
#print axioms twiceSpec
#check twice
#print twice
#print axioms twice
#check twiceZero
#print twiceZero
#print axioms twiceZero
#check twiceEqual
#print twiceEqual
#print axioms twiceEqual

end Lean4Academy.Chapter00.Lesson06
