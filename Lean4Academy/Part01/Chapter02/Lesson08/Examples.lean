module

public import Lean4Academy.Part01.Chapter02.Lesson03.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson08

open Lean4Academy.Part01.Chapter02.Lesson02

open Lean4Academy.Part01.Chapter02.Lesson03

universe u v

def specialize {A : Type u} {B : A → Type v}
    (f : (x : A) → B x) (a : A) : B a := f a

#check @specialize
#check specialize choose true
#check (specialize choose false : Nat)
#check (⟨true, false⟩ : Sigma Payload)

theorem explicitCall :
    specialize choose true = @specialize Bool Payload choose true := by
  rfl

#check specialize
#print specialize
#print axioms specialize
#check explicitCall
#print explicitCall
#print axioms explicitCall

end Lean4Academy.Part01.Chapter02.Lesson08
