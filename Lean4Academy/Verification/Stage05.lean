module

import Mathlib

namespace Lean4Academy.Verification.Stage05

theorem addZeroDirect : ∀ n : ℕ, n + 0 = n :=
  fun n => Nat.add_zero n

theorem addZeroRfl : ∀ n : ℕ, n + 0 = n := by
  intro n
  rfl

theorem addZeroOmega : ∀ n : ℕ, n + 0 = n := by
  intro n
  omega

#check addZeroDirect
#check addZeroRfl
#check addZeroOmega

#print addZeroDirect
#print addZeroRfl
#print addZeroOmega

#print axioms addZeroDirect
#print axioms addZeroRfl
#print axioms addZeroOmega

end Lean4Academy.Verification.Stage05
