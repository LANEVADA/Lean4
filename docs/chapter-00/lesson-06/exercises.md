# Exercises · 0.6

**1.** Calculate $D(D(2))$ by expanding definitions. Which part is evaluation?

**2.** Give a function distinct from doubling and from the zero function that sends zero to zero and preserves equality. Show where it fails the stronger specification.

**3.** Suppose $a=b$. Prove that applying the packing operation twice preserves equality. Identify the intermediate equality.

## Formal target

Run `lake build Lean4Academy.Chapter00.Lesson06.Exercises` from the repository root. The declaration below names a proposition. In a scratch file, import `Lean4Academy.Chapter00.Lesson06.Exercises` and open `Lean4Academy.Chapter00.Lesson06`. Write a complete proof of `task` before reading the answer. See the [scratch-file instructions](../index.md#try-a-proof-on-your-own) for the first steps.

```lean4
--8<-- "Chapter00/Lesson06/Exercises.lean"
```

[Return to 0.6 First Formal Definitions and Theorems](index.md) · [Worked solutions](solutions.md)
