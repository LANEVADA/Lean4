# Solutions · 2.7

## 1 · Basic

It consumes a function, hence is higher-order. The input and output of that function and the final result are fixed at natural numbers.

## 2 · Intermediate

Before binding, the maximum data level is 1. The universe domains for the three binders have levels 1, 2 and 1. The total maximum is 2.

## 3 · Advanced

The intermediate output is fed to the very same function. An endomorphism $A\to A$ satisfies both positions. Use the type as an explicit parameter in `iterateTwo`. In the call to `pipe` Lean infers all three type arguments as $A$. Unfolding both wrappers gives the desired expression.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson07/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-08/index.md)
