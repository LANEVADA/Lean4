# 2.7 Polymorphism and Higher-order Types

## Learning objectives

Distinguish abstraction over types from abstraction over functions. Derive a universe-polymorphic composition operator and trace a concrete specialization.

**Starting point.** Use Π introduction and the level calculation in [2.6](../lesson-06/index.md). A conversion pipeline should work for a number followed by a Boolean test, or for unrelated domains, without duplicating its definition.

## Two kinds of generality

A **polymorphic** definition can be instantiated at different types. A **higher-order** function takes a function as input or returns a function. These descriptions answer different questions. A function that takes a natural-number endomorphism $f:\mathrm{Nat}\to\mathrm{Nat}$ and returns $f(0)$ is higher-order while fixing every data type. The identity schema $\Pi_{A:\mathcal U_i} A\to A$ is polymorphic even when a particular call passes only a number.

Universe polymorphism adds another distinction. A declaration may be checked for arbitrary universe levels $u,v,w$ and instantiated at particular levels. These parameters are external to the ordinary term binders. We do not quantify over an internal type of all universes.

## Reconstruct composition from its constraints

Fix $A:\mathcal U_u$, $B:\mathcal U_v$ and $C:\mathcal U_w$. We want to process an $A$ in two stages. Suppose the first stage is $f:A\to B$. The next stage must accept a $B$, so choose $g:B\to C$.

In the extended context $\Delta=(A,B,C,f,g,x:A)$, where the earlier entries have the types above, the application steps are

$$
\frac{
 \Delta\vdash g:B\to C\qquad
 \frac{\Delta\vdash f:A\to B\quad\Delta\vdash x:A}{\Delta\vdash f\,x:B}
}{\Delta\vdash g\,(f\,x):C}.
$$

Discharge $x$, then $g$, then $f$. The result has type
$(A\to B)\to(B\to C)\to A\to C$.
Finally abstract the type variables in the surrounding context to obtain

$$
\Pi_{A:\mathcal U_u}\Pi_{B:\mathcal U_v}\Pi_{C:\mathcal U_w}
(A\to B)\to(B\to C)\to A\to C.
$$

The body after the three type binders lives at $\max(u,v,w)$. Including the binders raises the level to $\max(u+1,v+1,w+1)$. This calculation uses only the data rules from 2.6.

## Follow the elaborated call


```lean4
--8<-- "Part01/Chapter02/Lesson07/Examples.lean"
```

The braces mark implicit type arguments. `@pipe` displays them. The first stage `Nat.succ` fixes $A=B=\mathrm{Nat}$. The second receives a natural number and tests whether it equals 3, fixing $C=\mathrm{Bool}$. Here `==` produces a Boolean. The proposition in `runPipe` instead uses `=` to state an equation.

Supplying just the two stages gives a function of type `Nat → Bool`. At 2 the intermediate result is 3, so evaluation returns true. The general theorem follows by expanding the function definition, independently of any particular equality test.

**Common mistake.** High generality does not make arbitrary stages composable. Reversing the stages would pass a Boolean into the natural-number successor function. No choice of the implicit middle type can satisfy both constraints.

## Exercises

Is a function taking $f:\mathrm{Nat}\to\mathrm{Nat}$ to $f(0)$ higher-order? Which data types can vary?

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

Compare [2.1](../lesson-01/index.md) with [Lean functions](https://lean-lang.org/doc/reference/latest/The-Type-System/Functions/) and [universe polymorphism](https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/).

[Chapter overview](../index.md)
