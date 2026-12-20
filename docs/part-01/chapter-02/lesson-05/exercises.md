# Exercises · 2.5

## 1 · Basic

Write the constructor expression for three steps. Which argument of the step case is a natural number for the length motive?

## 2 · Intermediate

Choose the constant motive $\mathrm{Bool}$, the initial result true and a step that negates the recursive result. Compute the results at zero, one and two steps.

## 3 · Advanced

Define `ticks` by structural recursion, starting at 1 and incrementing the recursive result. Prove `task ticks` using a varying motive. Explain the types of the two step arguments.

## Formal target

Build `lake build Lean4Academy.Part01.Chapter02.Lesson05.Exercises`. In a fresh scratch file import `Lean4Academy.Part01.Chapter02.Lesson05.Exercises` and open `Lean4Academy.Part01.Chapter02.Lesson05`. Keep the target fixed. See the [practice workflow](../index.md#practice-workflow).

```lean4
--8<-- "Part01/Chapter02/Lesson05/Exercises.lean"
```

[Lesson](index.md) · [Worked solutions](solutions.md)
