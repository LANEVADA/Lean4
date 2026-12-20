# 1.8 Type Inference and Elaboration

## Learning objectives

Distinguish explicit from implicit arguments, predict an inferred type and use a small annotation to resolve uncertainty.

**Starting point.** You need functions and the difference between natural and integer values. Suppose you want one function that returns its input unchanged, both for a Boolean flag and for an integer reading.

## One rule, several input types

In `keep {α : Type} (x : α) : α` the name `α` stands for a type. Both occurrences after the braces refer to that same type. The braces let Lean infer the type argument at ordinary calls. The parentheses mark the value argument that the caller supplies. For now, use this as a way to express “return a value of the same type.” The formal rules belong to [Chapter 02](../../chapter-02/index.md).

**Type inference** recovers missing type information. **Elaboration** includes this work along with resolving names, notation and implicit arguments. The kernel subsequently checks the completed expression.

## Trace the available information


```lean4
--8<-- "Part01/Chapter01/Lesson08/Examples.lean"
```

Read `@keep` as asking Lean to expose the normally implicit argument. For `keep true`, the input has type `Bool`. Matching that against the declared input type fixes `α` to `Bool`, so the result is also Boolean. In the next line the integer annotation fixes `α` to `Int` even though 3 could also denote a natural number.

Information can flow inward as well. In the last lambda check, the expected function type supplies the type of `n`. Once `n` is known to be natural, Lean can interpret the addition accordingly.

## How much can the type tell us?

A signature `Nat → Nat` fits both the identity and a constant zero function. The output type alone cannot prove an input was preserved. For `keepNat`, substitute the input into the body of `keep`. It returns that very input, and reflexivity verifies the equation for every natural number.

If Lean cannot infer a type, inspect the smallest uncertain expression. Add an annotation where the mathematical intent is clear, then check the larger call. Inference cannot decide whether your application requires signed or unsigned arithmetic.

**Takeaway.** Track which information comes from arguments, which comes from the expected result and which must come from the programmer.

## Exercises

Which argument of `keep` is normally implicit? Which value determines it in `keep false`?

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Elaboration and Compilation](https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/) gives the technical account. See [1.3](../lesson-03/index.md) for a numerical example where the annotation matters.

[Chapter overview](../index.md)
