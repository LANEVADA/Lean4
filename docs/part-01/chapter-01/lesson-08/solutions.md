# Solutions · 1.8

**1.** The type parameter is implicit. The supplied value `false` has type `Bool`, so Lean uses `Bool`.

**2.** Yes. The constant true function changes false to true. The signature restricts the result type but does not demand equality with the input.

**3.** Lean infers `Bool` from the flag. Unfolding `pass` and `keep` returns the same flag. After introducing it, reflexivity proves the equation.

## Checked solution

```lean4
--8<-- "Part01/Chapter01/Lesson08/Solutions.lean"
```

[Exercises](exercises.md) · [Mastery test](../test.md)
