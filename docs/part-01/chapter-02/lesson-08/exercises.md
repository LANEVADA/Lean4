# Exercises · 2.8

## 1 · Basic

What result type does `specialize choose false` synthesize? What does it compute to?

## 2 · Intermediate

Derive the checking judgment for $\lambda x.\,x$ at $\Pi_{x:\mathrm{Bool}}\mathrm{Bool}$. Then identify the failed premise if the codomain is changed to $\mathrm{Nat}$.

## 3 · Advanced

Define `inspectTag` using `specialize` with an explicit named family argument but an inferred domain. Prove `task inspectTag`. Explain why one proof works for both tags.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson08.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson08.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson08`. Also open `Lean4Academy.Part01.Chapter02.Lesson02` and `Lean4Academy.Part01.Chapter02.Lesson03`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson08/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
