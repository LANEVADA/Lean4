module

public import Lean4Academy.Part01.Chapter01.Lesson06.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson06

def care (s : Shipment) : Bool :=
  match s with
  | .waiting => false
  | .sent p => p.fragile

theorem solution : task care :=
  ⟨rfl, fun _ => rfl⟩

#check care
#print care
#print axioms care
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter01.Lesson06
