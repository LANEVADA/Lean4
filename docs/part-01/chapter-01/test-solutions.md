# Chapter 01 · Test solutions

1. Addition is outermost in the first expression. The product is 12, giving 14. Multiplication is outermost in the second. The sum is 6, giving 18. Use `#check` to inspect a type.
2. The product is zero at quantity zero, so the fixed fee gives 3. Placing the fee inside the product would incorrectly give zero. For arbitrary inputs the body expands to the specified expression.
3. Natural subtraction gives zero. Integer subtraction gives $2-6=-4$, retaining direction and magnitude. Converting a natural zero afterward would have lost both.
4. First apply the operation to the input, then feed its result into the same operation. With the given lambda, 5 becomes 7 and then 9. Parentheses group the inner call. Unfolding the implementation gives the required nesting for every function and input.
5. The successor branch maps `Nat.succ k` to `k`. Its input is constructed by adding one to that predecessor. A wildcard first would capture 2 and return 0 instead of 1.
6. Only the sent case contains a parcel. Project its count, then apply the box function. Three boxes hold 18 items. The true flag would give the same capacity. The two proof components check the waiting result and the sent law for an arbitrary parcel.
7. Import `Lean4Academy.Part01.Chapter01.Lesson07.Examples` for the definitions. Opening `Lean4Academy.Part01.Chapter01.Lesson07` shortens the names. Using crates would give 36, contradicting the specified 18 for three boxes.
8. Lean infers the implicit type parameter from the explicit argument. The two result types are `Bool` and `Int`. A function returning a constant of the expected type could still change the value. To establish preservation, inspect the definition and prove the equation.

## Checked implementations

```lean4
--8<-- "Part01/Chapter01/TestSolution.lean"
```

**Review your work.** Require correct reasoning on all eight items, successful evaluation of all three cases and proofs of the exact targets. Compare axiom reports with the reference proofs, which use no axioms. Explain any discrepancy. Revisit the corresponding section and retry missed items before advancing.

[Return to the test](test.md) · [Chapter overview](index.md)
