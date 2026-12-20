# Exercises · 2.7

## 1 · Basic

Is a function taking $f:\mathrm{Nat}\to\mathrm{Nat}$ to $f(0)$ higher-order? Which data types can vary?

## 2 · Intermediate

Let $A:\mathcal U_0$, $B:\mathcal U_1$ and $C:\mathcal U_0$. Compute the level of the composition type before binding $A,B,C$ and after all three are bound.

## 3 · Advanced

Define `iterateTwo` for any type at level $u$ using `pipe`. Explain why its function argument must have matching input and output types. Prove `task`.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson07.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson07.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson07`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson07/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
