# Solutions · 1.4

**1.** It has type `Nat → Nat`. Substitution gives $2+5=7$.

**2.** At 0, two additions give 6 and multiplication gives 0.

**3.** Pass a function that maps a number to that number times two. Unfolding the outer call leaves two nested applications. Substitution produces $(x·2)·2$ directly.

## Checked solution

```lean4
--8<-- "Part01/Chapter01/Lesson04/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-05/index.md)
