module

@[expose] public section
namespace Lean4Academy.Chapter00.Lesson03

def next (n : Nat) : Nat := n + 1

#check next
#eval next 4

theorem nextFour : next 4 = 5 := by
  rfl

#print next
#print axioms next
#check nextFour
#print nextFour
#print axioms nextFour

end Lean4Academy.Chapter00.Lesson03
