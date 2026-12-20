# Exercises · 2.2

## 1 · Basic

Classify $P$, $P(\mathsf{true})$ and $\mathsf{false}$ in the judgment $\mathsf{false}:P(\mathsf{true})$.

## 2 · Intermediate

Extend $b:\mathrm{Bool},x:P(b)$ by $h:P(b)\to\mathrm{Nat}$. Derive the type of $h\,x$, then specialize the entire context at true.

## 3 · Advanced

Implement `reversed` with the opposite assignment of types to tags. Prove the two type equalities in `task reversed`. Explain why no equality between numbers and flags is involved.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson02.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson02.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson02`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson02/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
