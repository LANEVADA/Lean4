# Exercises · 2.4

## 1 · Basic

For $p:\Sigma_b P(b)$, why is $p.2:\mathrm{Nat}$ an invalid general judgment?

## 2 · Intermediate

Starting with a fixed type $D$, write the two maps between $A\times D$ and $\Sigma_{x:A}D$. Trace a round trip on a constructed pair.

## 3 · Advanced

Implement `pack` for any selector and any tag. Prove `task pack` and derive the type of the second projection of its output.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson04.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson04.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson04`. Also open `Lean4Academy.Part01.Chapter02.Lesson02`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson04/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
