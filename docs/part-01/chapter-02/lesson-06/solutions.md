# Solutions · 2.6

## 1 · Basic

The types are `Type`, `Type 1` and `Type 2` respectively. The expression `Type` has level 1, so the proposed argument does not fit.

## 2 · Intermediate

Both data constructions have level $\max(0,2)=2$. The last product has domain level 3 and body level 2, so the answer is 3.

## 3 · Advanced

The product $B\times A$ has level $\max(v,u)$, which Lean recognizes as the same maximum as $\max(u,v)$. When $v>u$, level $u$ alone is too small. Explicit level arguments on `task` show exactly which instance is being proved. The product is parenthesized in the specification to keep equality outside it.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson06/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-07/index.md)
