module

public import Lean4Academy.Part01.Chapter02.Lesson03.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Lesson04

open Lean4Academy.Part01.Chapter02.Lesson02

open Lean4Academy.Part01.Chapter02.Lesson03

def packet (b : Bool) : Sigma Payload := ⟨b, choose b⟩

def read (p : Sigma Payload) : Payload p.1 := p.2

def display (p : Sigma Payload) : Nat :=
  match p with
  | ⟨false, n⟩ => n
  | ⟨true, flag⟩ => Bool.toNat flag

#check Sigma.rec
#reduce display (packet false)
#reduce display (packet true)

theorem readPacket (b : Bool) : read (packet b) = choose b := by
  rfl

#check packet
#print packet
#print axioms packet
#check read
#print read
#print axioms read
#check display
#print display
#print axioms display
#check readPacket
#print readPacket
#print axioms readPacket

end Lean4Academy.Part01.Chapter02.Lesson04
