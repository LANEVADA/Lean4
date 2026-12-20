module

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson02

def Payload (b : Bool) : Type :=
  match b with
  | false => Nat
  | true => Bool

def count : Payload false := (7 : Nat)
def flag : Payload true := true

section
variable (b : Bool) (x : Payload b)
#check x
#check (fun y : Payload b => y) x
end

theorem countValue : count = (7 : Nat) := by
  rfl

#check Payload
#print Payload
#print axioms Payload
#check count
#print count
#print axioms count
#check flag
#print flag
#print axioms flag
#check countValue
#print countValue
#print axioms countValue

end Lean4Academy.Part01.Chapter02.Lesson02
