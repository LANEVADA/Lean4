# Solutions · 2.3

## 1 · Basic

By application and conversion the types are Boolean and natural number, respectively. The actual values are unconstrained beyond those types.

## 2 · Intermediate

In $c:C$ we have $c:C$ by lookup. Extend by $x:A$ and keep the judgment by weakening. Discharge $x$ to obtain a constant function $A\to C$. Discharge $c$ to obtain the outer arrow.

## 3 · Advanced

The match must return a natural number in the first branch and a Boolean in the second. Each call unfolds the definition, substitutes the tag and reduces the selected branch. Both component equalities then hold by reflexivity.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson03/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-04/index.md)
