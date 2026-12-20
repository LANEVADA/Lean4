module

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson05

inductive Steps where
  | start
  | more (previous : Steps)

#check Steps.rec

def length (s : Steps) : Nat :=
  match s with
  | .start => 0
  | .more t => Nat.succ (length t)

noncomputable def viaRec (s : Steps) : Nat :=
  Steps.rec (motive := fun _ => Nat) 0 (fun _ r => Nat.succ r) s

theorem agree (s : Steps) : viaRec s = length s :=
  Steps.rec (motive := fun t => viaRec t = length t)
    rfl (fun _ ih => congrArg Nat.succ ih) s

#check Steps
#print Steps
#print axioms Steps
#check length
#print length
#print axioms length
#check viaRec
#print viaRec
#print axioms viaRec
#check agree
#print agree
#print axioms agree

end Lean4Academy.Part01.Chapter02.Lesson05
