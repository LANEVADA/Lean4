# Solutions · 0.1

**1.** They check ten more instances. The definition already covers every input, including all ten, so the scope of the proof stays the same.

**2.** Zero gives $0+1=1$. One gives $1+1=2$, which differs from 1. The universal statement is false.

**3.** Apply the zero rule first to the outer addition and then to the inner one. The left side becomes $n+0$ and then $n$. Introducing an arbitrary input with `intro n` leaves the equality for `rfl`.

## Checked solution

```lean4
--8<-- "Chapter00/Lesson01/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-02/index.md)
