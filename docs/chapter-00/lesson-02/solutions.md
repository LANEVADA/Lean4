# Solutions · 0.2

**1.** The goal connects $a$ to $c$. The middle endpoint $b$ occurs twice in the premises but disappears from the conclusion.

**2.** Take $a=b=0$ and $c=d=1$. Both premises hold, but the endpoints differ.

**3.** Introduce the four numbers and three hypotheses in order. First compose the proofs of $a=b$ and $b=c$ to get $a=c$. This ends at the starting point of $c=d$, so one further application gives $a=d$.

## Checked solution

```lean4
--8<-- "Chapter00/Lesson02/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-03/index.md)
