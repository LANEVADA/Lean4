# Solutions · 1.3

**1.** Use `Int` for a whole-unit model. A credit of three units can then be represented by $-3$.

**2.** The pairs $(4,4)$ and $(4,6)$ both leave zero items. Their signed balances are 0 and $-2$.

**3.** The input order is earlier, then later. The subtraction reverses that order. A fall from 7 to 4 gives $4-7=-3$. Unfolding the definition proves the specification for every pair.

## Checked solution

```lean4
--8<-- "Part01/Chapter01/Lesson03/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-04/index.md)
