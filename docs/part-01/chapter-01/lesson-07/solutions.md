# Solutions · 1.7

**1.** Use `Crates.capacity 2` within the lesson namespace. It gives 24.

**2.** Write the full name `Lean4Academy.Part01.Chapter01.Lesson07.Boxes.capacity`. Opening a namespace shortens references without renaming declarations.

**3.** The capacities add because the containers are disjoint. One box and two crates hold $6+24=30$. The proof unfolds the wrapper and checks the same sum on both sides.

## Checked solution

```lean4
--8<-- "Part01/Chapter01/Lesson07/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-08/index.md)
