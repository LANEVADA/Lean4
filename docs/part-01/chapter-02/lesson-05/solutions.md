# Solutions · 2.5

## 1 · Basic

The history is $m(m(m(z)))$. The second argument is the computed natural length. The first is a history.

## 2 · Intermediate

The base result is true. One step negates it to false. Two steps negate false to true. The eliminator changes its output type when we change the motive.

## 3 · Advanced

Set $C(t)$ to the equation $\mathsf{ticks}(t)=L(t)+1$. At the base both expressions compute to 1. The step receives a history and evidence of that equation for the history. Applying successor to both sides yields the next case because adding one on the right computes to successor.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson05/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-06/index.md)
