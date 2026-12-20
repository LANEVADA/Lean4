# 1.1 Expressions and Basic Syntax

## Learning objectives

Separate an expression from a command, recover the grouping of an arithmetic expression and choose a command that supplies the evidence you need.

**Starting point.** You need natural-number arithmetic and the [Chapter 00 distinction between calculation and proof](../../../chapter-00/lesson-01/index.md). A shop sells three packs of four items plus two loose items. Where should the parentheses go?

## Read from the outside in

An **expression** is a piece of Lean syntax that can stand for a value once its meaning and type have been determined. A numeral, a sum and an equality can all be expressions. A **command** asks Lean to do something at the file level. For example, `#eval` requests a computation and `theorem` introduces a named result.

The outermost operation tells you how an expression is assembled. Multiplication binds more tightly than addition. In $2+3·4$ the last operation is addition. Compute the product first to get $2+12=14$. In $(2+3)·4$ the outer operation is multiplication. There are now five groups of four, giving 20. Both expressions are valid, but only the first describes the order.

## Predict, then run

Find the three initial commands. Predict which one will tell you the type and which two will print numbers.

```lean4
--8<-- "Part01/Chapter01/Lesson01/Examples.lean"
```

The colon inside parentheses specifies the type of the expression. `Nat` includes zero. Check the output in order: a natural-number type, 14, then 20. The first equality proof is an `example`, useful when you want the checker to verify a claim without choosing a reusable name. The second is a named theorem. Both use `rfl` because evaluating the two sides by Lean’s computation rules gives the same numeral.

## A syntax trap

An equality such as `2 + 3 * 4 = 14` is a proposition. The symbol `:=` instead introduces the body of a declaration. In the named theorem, everything between the type colon and `:=` says what must hold. Everything after `:=` supplies the proof. The indentation beneath `by` groups the proof steps.

**Takeaway.** Check grouping before debugging a calculation. A proof of the wrong grouping can succeed.

## Exercises

What quantity does $(2+3)·4$ count, and which part of the original order has changed?

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Interacting with Lean](https://lean-lang.org/theorem_proving_in_lean4/Interacting-with-Lean/) covers inspection commands. Revisit [proof terms](../../../chapter-00/lesson-03/index.md) if the output of `#print` is unfamiliar.

[Chapter overview](../index.md)
