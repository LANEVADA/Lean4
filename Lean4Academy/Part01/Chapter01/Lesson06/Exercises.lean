module

public import Lean4Academy.Part01.Chapter01.Lesson06.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson06

def task (care : Shipment → Bool) : Prop :=
  care .waiting = false ∧ ∀ p : Parcel, care (.sent p) = p.fragile

#check task
#print task
#print axioms task

end Lean4Academy.Part01.Chapter01.Lesson06
