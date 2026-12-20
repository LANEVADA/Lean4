# Solutions · 2.2

## 1 · Basic

$P$ is the family, $P(\mathsf{true})$ computes to the Boolean type, and false is a term of that type. The true index and the false payload have distinct roles.

## 2 · Intermediate

The domain of $h$ agrees with the type of $x$, giving $h\,x:\mathrm{Nat}$. After substitution the remaining context is $x:\mathrm{Bool},h:\mathrm{Bool}\to\mathrm{Nat}$. The result type stays fixed.

## 3 · Advanced

Each branch returns a type. The first equation reduces to equality of the Boolean type with itself and the second to equality of the natural-number type with itself. The paired proof supplies both checks. No element of either type needs to be constructed.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson02/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-03/index.md)
