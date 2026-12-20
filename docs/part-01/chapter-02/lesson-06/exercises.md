# Exercises · 2.6

## 1 · Basic

Give the types of `Nat`, `Type` and `Type 1`. Can `Type` itself be supplied to a parameter requiring `Type 0`?

## 2 · Intermediate

For $A:\mathcal U_0$ and $B:A\to\mathcal U_2$, derive the levels of $\Pi_{a:A}B(a)$ and $\Sigma_{a:A}B(a)$. Then compute the level of $\Pi_{A:\mathcal U_2}(A\to A)$.

## 3 · Advanced

Define `reversePair` on two independent universe levels, returning the ordinary product in reversed order. Prove `task` at those levels. Explain why choosing the first level alone is insufficient.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson06.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson06.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson06`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson06/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
