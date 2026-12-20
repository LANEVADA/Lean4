module

public import Lean4Academy.Part01.Chapter02.Lesson05.Exercises

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson05

def ticks (s : Steps) : Nat :=
  match s with
  | .start => 1
  | .more t => Nat.succ (ticks t)

theorem solution : task ticks :=
  Steps.rec (motive := fun t => ticks t = length t + 1)
    rfl (fun _ ih => congrArg Nat.succ ih)

#check ticks
#print ticks
#print axioms ticks
#check solution
#print solution
#print axioms solution

end Lean4Academy.Part01.Chapter02.Lesson05
