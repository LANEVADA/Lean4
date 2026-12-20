# Solutions · 0.3

**1.** Elaboration resolves the operation using type information. The kernel checks the elaborated proof.

**2.** No. Both counters can have natural inputs and natural outputs. That type alone places no condition on how the output varies.

**3.** The outer call expands to the inner result plus one. Expanding the inner call gives $(n+1)+1$. The parentheses already agree, so no associativity theorem is needed.

## Checked solution

```lean4
--8<-- "Chapter00/Lesson03/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-04/index.md)
