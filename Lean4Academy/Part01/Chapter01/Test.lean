module

public import Lean4Academy.Part01.Chapter01.Lesson06.Examples
public import Lean4Academy.Part01.Chapter01.Lesson07.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01
open Lesson06 Lesson07

def quoteSpec (quote : Nat → Nat → Nat) : Prop :=
  ∀ p n : Nat, quote p n = p * n + 3

def dispatchSpec (dispatch : Shipment → Nat) : Prop :=
  dispatch .waiting = 0 ∧
  ∀ p : Parcel, dispatch (.sent p) = Boxes.capacity p.count

def repeatSpec (repeatOp : (Nat → Nat) → Nat → Nat) : Prop :=
  ∀ (f : Nat → Nat) (x : Nat), repeatOp f x = f (f x)

#check quoteSpec
#print quoteSpec
#print axioms quoteSpec
#check dispatchSpec
#print dispatchSpec
#print axioms dispatchSpec
#check repeatSpec
#print repeatSpec
#print axioms repeatSpec

end Lean4Academy.Part01.Chapter01
