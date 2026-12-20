module

public import Lean4Academy.Part01.Chapter01.Lesson05.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson05

def firstOr (n : Nat) : Nat :=
  match n with
  | 0 => 9
  | Nat.succ k => k

theorem solution : task firstOr :=
  ⟨rfl, fun _ => rfl⟩

#check firstOr
#print firstOr
#print axioms firstOr
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter01.Lesson05
