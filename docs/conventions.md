# Rendering conventions

Use dollar delimiters for inline mathematics such as $n \in \mathbb{N}$ and double dollars for display mathematics. This rendering sample uses the existing verification target.

$$
\forall n \in \mathbb{N}, \quad n+0=n
$$

Use the lean4 fence with a snippet path relative to Lean4Academy. The following lines come from the verification module.

```lean4
--8<-- "Verification/Stage05.lean:7:8"
```

Use [the review checklist](development/lesson-template.md) to compare published notation with the verified source.
