# 2.4 Σ-types and Dependent Pairs

## Learning objectives

Build a dependent pair, derive its projection types and use a pair eliminator with a result type that may mention the pair.

**Starting point.** Section [2.3](../lesson-03/index.md) built a selector covering all tags. A message on the wire carries just one tag and one payload. The receiver must be able to recover their relationship.

## Package a local dependency

In the context $b:\mathrm{Bool},x:P(b)$ the second declaration depends on the first. To pass both to a function as one value, retain the index alongside the data. This gives the **dependent sum** $\Sigma_{b:\mathrm{Bool}}P(b)$.

In the set interpretation, the sum is a disjoint union of tagged fibers. If two fibers contain the same underlying value, their tags still distinguish the pairs. By contrast, the dependent product requires a choice at every index. With one empty fiber and one inhabited fiber a sum can have a member even though the product has none.

## Formation and introduction

The premises for forming a family are the same as for Π. What changes is the evidence needed to construct a member.

$$
\frac{\Gamma\vdash A\;\mathsf{type}\quad\Gamma,x:A\vdash B(x)\;\mathsf{type}}
     {\Gamma\vdash\Sigma_{x:A}B(x)\;\mathsf{type}}
\qquad
\frac{\Gamma\vdash a:A\quad\Gamma\vdash b:B(a)}
     {\Gamma\vdash\langle a,b\rangle:\Sigma_{x:A}B(x)}.
$$

Choose the first term before checking the second. For example, $\langle\mathsf{false},7\rangle$ is valid because $P(\mathsf{false})$ computes to $\mathrm{Nat}$. Keeping 7 but changing the tag to true would demand a Boolean.

## Eliminate by projection

For $S=\Sigma_{x:A}B(x)$ the guaranteed information is

$$
\frac{\Gamma\vdash p:S}{\Gamma\vdash p.1:A}
\qquad
\frac{\Gamma\vdash p:S}{\Gamma\vdash p.2:B(p.1)}.
$$

The type of the second projection is meaningful because the first rule supplies the index. On a constructed pair,
$\langle a,b\rangle.1\equiv a$ and $\langle a,b\rangle.2\equiv b$.
In the second law $B(\langle a,b\rangle.1)$ converts to $B(a)$, so both sides have compatible types.

**Worked derivation.** Given a selector $f:\Pi_{x:A}B(x)$ in $\Gamma$, extend to $\Delta=\Gamma,a:A$.

$$
\frac{
 \Delta\vdash a:A\qquad
 \frac{\Delta\vdash f:\Pi_{x:A}B(x)\quad\Delta\vdash a:A}
      {\Delta\vdash f\,a:B(a)}
}{\Delta\vdash\langle a,f\,a\rangle:S}.
$$

Abstracting $a$ gives a function $A\to S$. Although its value varies with $a$, its output **type** is the same sum for all inputs. Reading the second component recovers $f\,a$ by projection.

## Eliminate by cases

Suppose the desired result for $p$ has type $C(p)$. The family $C$ is called the **motive**. To define a result for every pair it suffices to solve a single constructor case:

$$
\frac{\Gamma,p:S\vdash C(p)\;\mathsf{type}\quad
\Gamma,x:A,y:B(x)\vdash d(x,y):C(\langle x,y\rangle)}
{\Gamma\vdash \mathsf{split}(d):\Pi_{p:S}C(p)}.
$$

Its computation law is $\mathsf{split}(d)(\langle a,b\rangle)\equiv d(a,b)$. For the second projection choose $C(p)=B(p.1)$ and $d(x,y)=y$. The first projection law makes that branch type correct. This explains how the eliminator preserves dependencies.

## Lean implementation


```lean4
--8<-- "Part01/Chapter02/Lesson04/Examples.lean"
```

Lean uses `Sigma Payload`, also written `Σ b : Bool, Payload b` for this family. `read` has a dependent result. `display` instead has a fixed natural result. Matching the tag specializes the payload, so the false case returns a number directly while the true case converts a Boolean with `Bool.toNat`. The two reductions give 7 and 1. The printed type of `Sigma.rec` makes the motive visible.

**Common mistake.** For a constant family $B(x)=D$, the sum models an ordinary pair $A\times D$. Lean's `Prod` and `Sigma` remain distinct declarations. You can convert by unpacking and repacking the two components. Do not assume that a term of one type can simply be supplied at the other.

## Exercises

For $p:\Sigma_b P(b)$, why is $p.2:\mathrm{Nat}$ an invalid general judgment?

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Theorem Proving in Lean 4, Dependent Type Theory](https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/) discusses dependent pairs. [2.5](../lesson-05/index.md) generalizes the motive pattern to recursive data.

[Chapter overview](../index.md)
