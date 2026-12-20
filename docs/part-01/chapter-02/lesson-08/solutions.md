# Solutions · 2.8

## 1 · Basic

Substitution gives `Payload false`. The family computes to `Nat`. The selected value is 7, which is distinct from the type.

## 2 · Intermediate

Extend by $x:\mathrm{Bool}$. Lookup gives $x\Rightarrow\mathrm{Bool}$ in that context. Conversion by reflexivity checks the body. Close the lambda. The changed target would require $\mathrm{Bool}\equiv\mathrm{Nat}$, which fails.

## 3 · Advanced

The named argument `(B := Payload)` determines the family. Its domain and the selector both point to `Bool`. Unfolding the wrapper returns `choose b` without inspecting $b$. Both sides already agree before any case split.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson08/Solutions.lean"
```

[Exercises](exercises.md) · [Mastery test](../test.md)
