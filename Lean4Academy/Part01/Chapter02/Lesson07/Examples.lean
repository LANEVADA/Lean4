module

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson07

universe u v w

def pipe {A : Type u} {B : Type v} {C : Type w}
    (f : A → B) (g : B → C) (x : A) : C := g (f x)

#check @pipe
#check pipe Nat.succ (fun n : Nat => n == 3)
#eval pipe Nat.succ (fun n : Nat => n == 3) 2

theorem runPipe {A : Type u} {B : Type v} {C : Type w}
    (f : A → B) (g : B → C) (x : A) : pipe f g x = g (f x) := by
  rfl

#check pipe
#print pipe
#print axioms pipe
#check runPipe
#print runPipe
#print axioms runPipe

end Lean4Academy.Part01.Chapter02.Lesson07
