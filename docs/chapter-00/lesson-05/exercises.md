# Exercises · 0.5

**1.** Why can the default build pass even if your scratch file has errors?

**2.** Given $a=b$ and $c=b$, which equality must change direction to make a chain from $a$ to $c$?

**3.** Implement that chain. Use `Eq.trans` to compose equalities whose middle endpoints coincide.

## Formal target

Run `lake build Lean4Academy.Chapter00.Lesson05.Exercises` from the repository root. The declaration below names a proposition. In a scratch file, import `Lean4Academy.Chapter00.Lesson05.Exercises` and open `Lean4Academy.Chapter00.Lesson05`. Write a complete proof of `task` before reading the answer. See the [scratch-file instructions](../index.md#try-a-proof-on-your-own) for the first steps.

```lean4
--8<-- "Chapter00/Lesson05/Exercises.lean"
```

[Return to 0.5 Basic Lean Workflow](index.md) · [Worked solutions](solutions.md)
