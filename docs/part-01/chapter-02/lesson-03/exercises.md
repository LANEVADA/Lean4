# Exercises · 2.3

## 1 · Basic

For $f:\Pi_b P(b)$, state the types of $f\,\mathsf{true}$ and $f\,\mathsf{false}$ without assuming that $f$ is the default selector.

## 2 · Intermediate

Let $A$ and $C$ be fixed types. Derive $\lambda c:C.\lambda x:A.\,c:C\to(A\to C)$ using weakening and two Π introductions.

## 3 · Advanced

Implement `pick` as a dependent function choosing 2 at false and false at true. Prove `task pick`. Identify the computation steps for each projection of the specification.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson03.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson03.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson03`. Also open `Lean4Academy.Part01.Chapter02.Lesson02`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson03/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
