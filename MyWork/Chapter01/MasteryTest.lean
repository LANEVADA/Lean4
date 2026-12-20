-- Chapter 01 · Mastery test

import Lean4Academy.Part01.Chapter01.Test

open Lean4Academy.Part01.Chapter01 Lean4Academy.Part01.Chapter01.Lesson06 Lean4Academy.Part01.Chapter01.Lesson07

namespace MyWork.Chapter01

/-
2. **Functions.** Write `orderQuote` taking a unit price and a quantity, both natural numbers, in that order. Charge three units once per order in addition to the product. Predict the result for price 7 and quantity 0. Prove `quoteSpec orderQuote`.
-/

-- TODO 2
def orderQuote (p : Nat) (n : Nat) : Nat := ?todo_orderQuote

-- TODO 2
theorem quoteCorrect : quoteSpec orderQuote := ?todo_quoteCorrect

/-
4. **Application.** Write `repeatOp` taking a function on natural numbers and a natural input. Apply the function twice and prove `repeatSpec repeatOp`. Evaluate it at 5 with a lambda adding two. Explain the argument grouping.
-/

-- TODO 4
def repeatOp (f : Nat → Nat) (x : Nat) : Nat := ?todo_repeatOp

-- TODO 4
theorem repeatCorrect : repeatSpec repeatOp := ?todo_repeatCorrect

/-
6. **Data types.** Use the supplied `Shipment` and `Parcel` types. For this problem a parcel count measures boxes. Define `dispatch` by matching a shipment. Waiting contributes zero. A sent shipment contributes the capacity of its boxes using `Boxes.capacity`. Prove `dispatchSpec dispatch`. Evaluate a sent parcel with three boxes and a false handling flag. Can you infer the flag from the result?
-/

-- TODO 6
def dispatch (s : Shipment) : Nat := ?todo_dispatch

-- TODO 6
theorem dispatchCorrect : dispatchSpec dispatch := ?todo_dispatchCorrect

end MyWork.Chapter01
