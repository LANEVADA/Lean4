module

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Assessment

inductive Channel where
  | switch
  | meter

def Reading (c : Channel) : Type :=
  match c with
  | .switch => Bool
  | .meter => Nat

def initialSpec (f : (c : Channel) → Reading c) : Prop :=
  f .switch = false ∧ f .meter = (0 : Nat)

def Selector := (c : Channel) → Reading c

def storeSpec (save : Selector → Channel → Sigma Reading) : Prop :=
  ∀ (f : Selector) (c : Channel), save f c = ⟨c, f c⟩

def fetchSpec (fetch : (p : Sigma Reading) → Reading p.1) : Prop :=
  ∀ (c : Channel) (x : Reading c), fetch ⟨c, x⟩ = x

#check Channel
#print Channel
#print axioms Channel
#check Reading
#print Reading
#print axioms Reading
#check initialSpec
#print initialSpec
#print axioms initialSpec
#check Selector
#print Selector
#print axioms Selector
#check storeSpec
#print storeSpec
#print axioms storeSpec
#check fetchSpec
#print fetchSpec
#print axioms fetchSpec

end Lean4Academy.Part01.Chapter02.Assessment
