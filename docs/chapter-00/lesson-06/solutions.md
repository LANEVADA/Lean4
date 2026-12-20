# Solutions · 0.6

**1.** $D(2)=2+2=4$, then $D(4)=4+4=8$. Computing these closed expressions gives a value for one input.

**2.** The identity function sends $n$ to $n$. It preserves zero and equality, but at 1 it gives 1, where doubling gives 2 and the zero function gives 0.

**3.** First obtain $D(a)=D(b)$ by congruence. Apply congruence again to this intermediate equality to get $D(D(a))=D(D(b))$. The inner argument of the outer proof is itself a proof.

## Checked solution

```lean4
--8<-- "Chapter00/Lesson06/Solutions.lean"
```

[Exercises](exercises.md) · [Chapter test](../test.md)
