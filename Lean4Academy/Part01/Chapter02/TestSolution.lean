module

import Lean4Academy.Part01.Chapter02.Test

namespace Lean4Academy.Part01.Chapter02.Assessment

def initial (c : Channel) : Reading c :=
  match c with
  | .switch => false
  | .meter => (0 : Nat)

theorem initialOK : initialSpec initial := ⟨rfl, rfl⟩

def save (f : Selector) (c : Channel) : Sigma Reading := ⟨c, f c⟩

theorem saveOK : storeSpec save := by
  intro f c
  rfl

def fetch (p : Sigma Reading) : Reading p.1 := p.2

theorem fetchOK : fetchSpec fetch := by
  intro c x
  rfl

#check initial
#print initial
#print axioms initial
#check initialOK
#print initialOK
#print axioms initialOK
#check save
#print save
#print axioms save
#check saveOK
#print saveOK
#print axioms saveOK
#check fetch
#print fetch
#print axioms fetch
#check fetchOK
#print fetchOK
#print axioms fetchOK

end Lean4Academy.Part01.Chapter02.Assessment
