module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson08

def keep {α : Type} (x : α) : α := x

#check @keep
#check keep true
#check keep (3 : Int)
#check (fun n => n + 1 : Nat → Nat)

theorem keepNat (n : Nat) : keep n = n := by
  rfl

#check keep
#print keep
#print axioms keep
#check keepNat
#print keepNat
#print axioms keepNat

end Lean4Academy.Part01.Chapter01.Lesson08
