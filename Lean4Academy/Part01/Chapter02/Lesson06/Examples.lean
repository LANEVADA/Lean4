module

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson06

universe u v

#check Nat
#check Type
#check Type 1
#check (Type → Type)
#check (∀ α : Type u, α → α)

def carrierPair (A : Type u) (B : Type v) : Type (max u v) := A × B

def liftValue (A : Type u) (x : A) : ULift.{v} A := ⟨x⟩

theorem recover (A : Type u) (x : A) :
    (liftValue.{u, v} A x).down = x := by
  rfl

#check carrierPair
#print carrierPair
#print axioms carrierPair
#check liftValue
#print liftValue
#print axioms liftValue
#check recover
#print recover
#print axioms recover

end Lean4Academy.Part01.Chapter02.Lesson06
