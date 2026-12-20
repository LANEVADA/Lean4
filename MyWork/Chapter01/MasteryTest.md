# Chapter 01 · Mastery test

Work through all eight items without consulting the answer key. Write down predictions before evaluating. For items 2, 4 and 6 supply code, a proof of the stated specification and its axiom report. Use explicit parameters for named functions.

1. **Expressions.** Compare $2+4·3$ and $(2+4)·3$. Identify the outermost operation of each and compute both values. Which Lean command would you use to inspect a type?

**Answer 1**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

2. **Functions.** Write `orderQuote` taking a unit price and a quantity, both natural numbers, in that order. Charge three units once per order in addition to the product. Predict the result for price 7 and quantity 0. Prove `quoteSpec orderQuote`.

**Answer 2**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

3. **Annotations.** A signed inventory changes from 6 to 2. Compare the later reading minus the earlier one in natural and integer arithmetic. Explain which domain preserves the deficit.

**Answer 3**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

4. **Application.** Write `repeatOp` taking a function on natural numbers and a natural input. Apply the function twice and prove `repeatSpec repeatOp`. Evaluate it at 5 with a lambda adding two. Explain the argument grouping.

**Answer 4**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

5. **Patterns.** A predecessor function must return zero on zero. State its other branch using a successor pattern. Explain why the pattern variable is one less than the input and why a wildcard returning zero first would change the result.

**Answer 5**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

6. **Data types.** Use the supplied `Shipment` and `Parcel` types. For this problem a parcel count measures boxes. Define `dispatch` by matching a shipment. Waiting contributes zero. A sent shipment contributes the capacity of its boxes using `Boxes.capacity`. Prove `dispatchSpec dispatch`. Evaluate a sent parcel with three boxes and a false handling flag. Can you infer the flag from the result?

**Answer 6**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

7. **Modules.** Give the module path that defines both capacity functions. Explain the different roles of importing that module and opening its lesson namespace. What would substituting the crate function change in item 6?

**Answer 7**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

8. **Elaboration.** For a function declared with parameters `{α : Type} (x : α)` returning `x`, explain which parameter Lean normally infers. Predict the result type with input `true` and with input `(3 : Int)`. Explain whether either inferred type alone establishes a theorem of equality.

**Answer 8**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

## Formal targets

Run `lake build Lean4Academy.Part01.Chapter01.Test`. Work in a private copy of `MyWork/Chapter01/MasteryTest.lean`. Keep all three targets unchanged. Check your file with `lake env lean` followed by its path.

```lean4
module

public import Lean4Academy.Part01.Chapter01.Lesson06.Examples
public import Lean4Academy.Part01.Chapter01.Lesson07.Examples

@[expose] public section
namespace Lean4Academy.Part01.Chapter01
open Lesson06 Lesson07

def quoteSpec (quote : Nat → Nat → Nat) : Prop :=
  ∀ p n : Nat, quote p n = p * n + 3

def dispatchSpec (dispatch : Shipment → Nat) : Prop :=
  dispatch .waiting = 0 ∧
  ∀ p : Parcel, dispatch (.sent p) = Boxes.capacity p.count

def repeatSpec (repeatOp : (Nat → Nat) → Nat → Nat) : Prop :=
  ∀ (f : Nat → Nat) (x : Nat), repeatOp f x = f (f x)

#check quoteSpec
#print quoteSpec
#print axioms quoteSpec
#check dispatchSpec
#print dispatchSpec
#print axioms dispatchSpec
#check repeatSpec
#print repeatSpec
#print axioms repeatSpec

end Lean4Academy.Part01.Chapter01
```
