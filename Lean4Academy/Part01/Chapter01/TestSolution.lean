import Lean4Academy.Part01.Chapter01.Test

namespace Lean4Academy.Part01.Chapter01
open Lesson06 Lesson07

def orderQuote (p : Nat) (n : Nat) : Nat := p * n + 3

theorem quoteCorrect : quoteSpec orderQuote := by
  intro p n
  rfl

def dispatch (s : Shipment) : Nat :=
  match s with
  | .waiting => 0
  | .sent p => Boxes.capacity p.count

theorem dispatchCorrect : dispatchSpec dispatch :=
  ⟨rfl, fun _ => rfl⟩

def repeatOp (f : Nat → Nat) (x : Nat) : Nat := f (f x)

theorem repeatCorrect : repeatSpec repeatOp := by
  intro f x
  rfl

#eval orderQuote 7 0
#eval dispatch (.sent { count := 3, fragile := false })
#eval repeatOp (fun n : Nat => n + 2) 5

#check orderQuote
#print orderQuote
#print axioms orderQuote
#check quoteCorrect
#print quoteCorrect
#print axioms quoteCorrect
#check dispatch
#print dispatch
#print axioms dispatch
#check dispatchCorrect
#print dispatchCorrect
#print axioms dispatchCorrect
#check repeatOp
#print repeatOp
#print axioms repeatOp
#check repeatCorrect
#print repeatCorrect
#print axioms repeatCorrect

end Lean4Academy.Part01.Chapter01
