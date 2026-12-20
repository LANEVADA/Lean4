-- Chapter 00 · Mastery test

import Lean4Academy.Chapter00.Test

open Lean4Academy.Chapter00 Lean4Academy.Chapter00.Lesson06

namespace MyWork.Chapter00

/-
## 6A · Compare two totals

Three tray counts satisfy the comparisons in item 2. Prove that doubling the first and third counts gives equal totals. Use the exact proposition `finalTask`.
-/

-- TODO 6A
theorem answer6A : finalTask := ?todo_answer6A

/-
## 6B · Implement a new rule

A shipment contains two trays of $n$ items each, plus **one spare per shipment**. Write a function `packWithSpare` using `twice`. Predict the results for 0 and 3. Explain which input would expose a mistake if someone added a spare to each tray instead.

Read `packingSpec pack` as a claim about the proposed function `pack`. Its input and output are natural numbers. Prove `packingSpec packWithSpare` for every input. Explain why the two predicted values alone are insufficient.
-/

-- TODO 6B
def packWithSpare : Nat → Nat := ?todo_packWithSpare

-- TODO 6B
theorem answer6B : packingSpec packWithSpare := ?todo_answer6B

end MyWork.Chapter00
