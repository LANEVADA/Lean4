# Solutions · 0.5

**1.** Lake builds the selected targets and their dependencies. A scratch file outside that graph is never checked by that command.

**2.** Reverse $c=b$ to get $b=c$. Now the right endpoint of $a=b$ matches the left endpoint of $b=c$.

**3.** Introduce the numbers and hypotheses in the order written. Supply the reversed second comparison as the second argument of transitivity. The conclusion is $a=c$ without any change to the premises.

## Checked solution

```lean4
--8<-- "Chapter00/Lesson05/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-06/index.md)
