module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson03

def remaining (stock : Nat) (sold : Nat) : Nat := stock - sold

def balance (stock : Int) (sold : Int) : Int := stock - sold

#eval remaining 3 5
#eval balance 3 5

theorem shortage : balance 3 5 = -2 := by
  rfl

#check remaining
#print remaining
#print axioms remaining
#check balance
#print balance
#print axioms balance
#check shortage
#print shortage
#print axioms shortage

end Lean4Academy.Part01.Chapter01.Lesson03
