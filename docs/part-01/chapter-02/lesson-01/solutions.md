# Solutions · 2.1

## 1 · Basic

Only $g$ and $f$ are free. The abstraction binds every displayed occurrence of $x$ in its body.

## 2 · Intermediate

Rename the inner binder to $z:B$. The result is $\lambda z:B.\,y$, with $y:A$ still free. Writing $\lambda y:B.\,y$ instead captures the argument and gives the identity on $B$. Even when $A=B$ it changes which variable is used.

## 3 · Advanced

In the extended context, $f\,n:\mathrm{Bool}\to\mathrm{Nat}$, hence $f\,n\,b:\mathrm{Nat}$. Discharge $n$ and then $b$ to obtain $\mathrm{Bool}\to\mathrm{Nat}\to\mathrm{Nat}$. Abstracting over $f$ yields the requested input type for the specification. The call reduces to its body.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson01/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-02/index.md)
