# Chapter 01 · Mastery test

Work through all eight items without consulting the answer key. Write down predictions before evaluating. For items 2, 4 and 6 supply code, a proof of the stated specification and its axiom report. Use explicit parameters for named functions.

1. **Expressions.** Compare $2+4·3$ and $(2+4)·3$. Identify the outermost operation of each and compute both values. Which Lean command would you use to inspect a type?
2. **Functions.** Write `orderQuote` taking a unit price and a quantity, both natural numbers, in that order. Charge three units once per order in addition to the product. Predict the result for price 7 and quantity 0. Prove `quoteSpec orderQuote`.
3. **Annotations.** A signed inventory changes from 6 to 2. Compare the later reading minus the earlier one in natural and integer arithmetic. Explain which domain preserves the deficit.
4. **Application.** Write `repeatOp` taking a function on natural numbers and a natural input. Apply the function twice and prove `repeatSpec repeatOp`. Evaluate it at 5 with a lambda adding two. Explain the argument grouping.
5. **Patterns.** A predecessor function must return zero on zero. State its other branch using a successor pattern. Explain why the pattern variable is one less than the input and why a wildcard returning zero first would change the result.
6. **Data types.** Use the supplied `Shipment` and `Parcel` types. For this problem a parcel count measures boxes. Define `dispatch` by matching a shipment. Waiting contributes zero. A sent shipment contributes the capacity of its boxes using `Boxes.capacity`. Prove `dispatchSpec dispatch`. Evaluate a sent parcel with three boxes and a false handling flag. Can you infer the flag from the result?
7. **Modules.** Give the module path that defines both capacity functions. Explain the different roles of importing that module and opening its lesson namespace. What would substituting the crate function change in item 6?
8. **Elaboration.** For a function declared with parameters `{α : Type} (x : α)` returning `x`, explain which parameter Lean normally infers. Predict the result type with input `true` and with input `(3 : Int)`. Explain whether either inferred type alone establishes a theorem of equality.

## Formal targets

Run `lake build Lean4Academy.Part01.Chapter01.Test`. Work in a private copy of `MyWork/Chapter01/MasteryTest.lean`. Keep all three targets unchanged. Check your file with `lake env lean` followed by its path.

```lean4
--8<-- "Part01/Chapter01/Test.lean"
```

[Check the answer key](test-solutions.md) · [Chapter overview](index.md)
