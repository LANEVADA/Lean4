# Exercises · 2.1

## 1 · Basic

Which variables are free in $\lambda x:A.\,g\,(f\,x)$?

## 2 · Intermediate

In $y:A$, reduce $(\lambda x:A.\lambda y:B.\,x)\,y$. Show why a direct replacement using the same inner name gives the wrong binding.

## 3 · Advanced

Given $f:\mathrm{Nat}\to\mathrm{Bool}\to\mathrm{Nat}$, derive the type of $\lambda b:\mathrm{Bool}.\lambda n:\mathrm{Nat}.\,f\,n\,b$. Define `swap` taking $f$ first and prove `task swap`.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson01.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson01.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson01`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson01/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
