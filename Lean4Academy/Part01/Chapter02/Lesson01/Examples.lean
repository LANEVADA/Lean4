module

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson01

variable (A B C : Type)

def compose (g : B → C) (f : A → B) : A → C :=
  fun x : A => g (f x)

#check compose
#eval compose Nat Nat Nat (fun n => n * 2) (fun n => n + 1) 3

theorem compute (g : B → C) (f : A → B) (x : A) :
    compose A B C g f x = g (f x) := by
  rfl

#check compose
#print compose
#print axioms compose
#check compute
#print compute
#print axioms compute

end Lean4Academy.Part01.Chapter02.Lesson01
