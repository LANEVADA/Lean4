module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson02

def total (price : Nat) (units : Nat) : Nat :=
  price * units + 2

#check total
#eval total 3 4

theorem emptyOrder (price : Nat) : total price 0 = 2 := by
  rfl

#check total
#print total
#print axioms total
#check emptyOrder
#print emptyOrder
#print axioms emptyOrder

end Lean4Academy.Part01.Chapter01.Lesson02
