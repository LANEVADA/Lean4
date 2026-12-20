module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson07

namespace Boxes
def capacity (n : Nat) : Nat := n * 6
end Boxes

namespace Crates
def capacity (n : Nat) : Nat := n * 12
end Crates

#check Boxes.capacity
open Crates in
#eval capacity 2

theorem twoBoxes : Boxes.capacity 2 = 12 := by
  rfl

#check Boxes.capacity
#print Boxes.capacity
#print axioms Boxes.capacity
#check Crates.capacity
#print Crates.capacity
#print axioms Crates.capacity
#check twoBoxes
#print twoBoxes
#print axioms twoBoxes

end Lean4Academy.Part01.Chapter01.Lesson07
