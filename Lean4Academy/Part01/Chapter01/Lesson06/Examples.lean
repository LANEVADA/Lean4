module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson06

structure Parcel where
  count : Nat
  fragile : Bool

inductive Shipment where
  | waiting
  | sent (box : Parcel)

def shipped (s : Shipment) : Nat :=
  match s with
  | .waiting => 0
  | .sent box => box.count

#check Shipment.sent
#eval shipped (.sent { count := 4, fragile := true })

theorem sentCount (p : Parcel) : shipped (.sent p) = p.count := by
  rfl

#check Parcel
#print Parcel
#print axioms Parcel
#check Shipment
#print Shipment
#print axioms Shipment
#check shipped
#print shipped
#print axioms shipped
#check sentCount
#print sentCount
#print axioms sentCount

end Lean4Academy.Part01.Chapter01.Lesson06
