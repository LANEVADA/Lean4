# Solutions · 1.5

**1.** The unique predecessor is 7. The branch sees 7 while the original input is 8.

**2.** No. A function can agree with `previous` on successors and return 9 at zero. Zero never enters the successor branch.

**3.** Pattern match once. At zero the left component reduces to $9=9$. At a successor the right component reduces to $k=k$. The underscore in the proof function leaves the arbitrary input unnamed.

## Checked solution

```lean4
--8<-- "Part01/Chapter01/Lesson05/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-06/index.md)
