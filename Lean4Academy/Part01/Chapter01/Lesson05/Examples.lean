module

@[expose] public section
namespace Lean4Academy.Part01.Chapter01.Lesson05

def previous (n : Nat) : Nat :=
  match n with
  | 0 => 0
  | Nat.succ k => k

#eval previous 0
#eval previous 4

theorem undo (k : Nat) : previous (Nat.succ k) = k := by
  rfl

#check previous
#print previous
#print axioms previous
#check undo
#print undo
#print axioms undo

end Lean4Academy.Part01.Chapter01.Lesson05
