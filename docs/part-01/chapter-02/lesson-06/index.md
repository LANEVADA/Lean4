# 2.6 Universes and Universe Hierarchy

## Learning objectives

Calculate universe levels, explain predicativity and distinguish a level parameter from a term variable.

**Starting point.** Section [2.2](../lesson-02/index.md) treated a type as the output of a function. What is the type of that output, and can the same collection safely contain itself?

## What classifies a type?

A numeral may have type `Nat`. The expression `Nat` itself has type `Type`. A **universe** is a type whose elements are types at a given level. Write $\mathcal U_i$ for the data universe `Type i`. Our earlier shorthand $A\;\mathsf{type}$ suppressed a level. We can now make the judgment explicit as $A:\mathcal U_i$.

Lean uses a hierarchy. In the following display each colon represents a separate judgment.

$$
\mathrm{Nat}:\mathcal U_0,\qquad
\mathcal U_0:\mathcal U_1,\qquad
\mathcal U_1:\mathcal U_2.
$$

A typing judgment is not transitive. From $a:A$ and $A:\mathcal U_i$ it does not follow that $a:\mathcal U_i$. In particular, a natural number is not a type merely because the natural-number type lives in a universe.

## Why stratify?

Suppose we try to quantify over every type in a single universe $U$, including $U$ itself. If $U:U$ and the same universe is closed under unrestricted dependent products, a type-level construction can range over a collection that contains the construction's own type. The usual level distinction that blocks circular self-instantiation has disappeared.

In a sufficiently expressive dependent calculus, unrestricted **Type-in-Type** leads to Girard's paradox. This is a metatheoretic result. The observation about circularity motivates the restriction but does not prove the paradox. A simple slogan about a set containing itself is not a derivation of inconsistency. We study the consequence for type formation here.

Lean's data universes are **predicative**. Quantifying over all types in $\mathcal U_i$ incurs the cost of the domain $\mathcal U_i:\mathcal U_{i+1}$. The resulting data type cannot stay at level $i$ merely because each output individually lives there.

## Compute the level of a construction

For data families the formation rule for Π is

$$
\frac{\Gamma\vdash A:\mathcal U_i\quad
      \Gamma,x:A\vdash B(x):\mathcal U_j}
     {\Gamma\vdash\Pi_{x:A}B(x):\mathcal U_{\max(i,j)}}.
$$

The same maximum applies to ordinary `Sigma` with data fibers. The domain and all possible results must be accounted for. Take $I_i=\Pi_{A:\mathcal U_i}(A\to A)$. Work from the inside out:

1. In the context $A:\mathcal U_i$, both copies of $A$ have level $i$. The arrow has level $\max(i,i)=i$.
2. The outer binder ranges over the universe itself, of level $i+1$.
3. Hence $I_i:\mathcal U_{\max(i+1,i)}=\mathcal U_{i+1}$.

An identity function at level $i$ can take an ordinary type of that level. To take $\mathcal U_i$ itself as its type argument, instantiate the identity construction one level higher.

## What Lean actually prints


```lean4
--8<-- "Part01/Chapter02/Lesson06/Examples.lean"
```

`Type` abbreviates `Type 0`. The output for `Type → Type` is `Type 1`. In `carrierPair` the two argument types are supplied independently. Their product lives at the maximum level. The declaration `universe u v` introduces level parameters, which are not natural-number inputs to a Lean function.

Lean's data universes are **noncumulative**. A term of `Type u` is not automatically accepted at a strictly higher level. `ULift.{v} A` builds a new type at the maximum of the original level and $v$. Its constructor wraps a value, and `down` retrieves it. The recovery theorem follows by the projection rule. The wrapper supplies an explicit bridge, not a definitional identification of different universes.

## The boundary of the simplified rule

Lean writes `Prop` as `Sort 0` and `Type u` as `Sort (u+1)`. The general Π sort uses `imax`. For a result in `Prop` the product remains in `Prop` even over a large domain. Otherwise the sort level is the maximum. Thus the data-only formula above must not be applied blindly to propositions. The logical use of this distinction comes in Chapter 03.

**Common mistake.** Counting the level of the values supplied for $A$ instead of the level of the binder's domain loses the successor in $I_i$.

## Exercises

Give the types of `Nat`, `Type` and `Type 1`. Can `Type` itself be supplied to a parameter requiring `Type 0`?

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Lean Language Reference, Universes](https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/) gives the precise rules for levels, lifts and impredicativity. See also [Theorem Proving in Lean 4, Dependent Type Theory](https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/).

[Chapter overview](../index.md)
