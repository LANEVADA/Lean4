module

public import Lean4Academy.Part01.Chapter02.Lesson02.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson03

open Lean4Academy.Part01.Chapter02.Lesson02

def choose : (b : Bool) → Payload b :=
  fun b => match b with
    | false => (7 : Nat)
    | true => true

#check (∀ b : Bool, Payload b)
#check (choose false : Nat)
#check (choose true : Bool)

def atTag (f : (b : Bool) → Payload b) (b : Bool) : Payload b := f b

theorem chosen : atTag choose false = (7 : Nat) := by
  rfl

#check choose
#print choose
#print axioms choose
#check atTag
#print atTag
#print axioms atTag
#check chosen
#print chosen
#print axioms chosen

end Lean4Academy.Part01.Chapter02.Lesson03
