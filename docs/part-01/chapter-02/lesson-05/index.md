# 2.5 Inductive Types and Their Eliminators

## Learning objectives

Derive an eliminator from constructors, distinguish recursive results from recursive inputs and prove agreement of two definitions by a dependent motive.

**Starting point.** You need [pattern matching](../../chapter-01/lesson-05/index.md) and the motive of a [pair eliminator](../lesson-04/index.md). Imagine a record that stores only how many steps have been added, one constructor at a time.

## Introduction describes the possible shapes

Introduce a type $S$ of finite step histories. The formation judgment is $\vdash S\;\mathsf{type}$. It has two introduction rules:

$$
\frac{}{\vdash z:S}
\qquad
\frac{\Gamma\vdash t:S}{\Gamma\vdash m(t):S}.
$$

The empty history is $z$. The constructor $m$ adds one step. For example $m(m(z))$ is built by applying the second rule twice. We intend the least collection generated in this way. Just giving an arbitrary set a distinguished point and a self-map would not express that intention. The set might also contain elements unreachable from the point. The elimination principle lets us reason about the generated type as a whole.

## Read the eliminator from the constructors

Choose a family $C:S\to\mathcal U$. We want a function $R$ that returns a value of $C(s)$ for each $s$. What must we supply?

- For $z$ there is no smaller input, so we need $c_z:C(z)$.
- For $m(t)$ we receive the previous history $t$ and the result already built for it, of type $C(t)$. From those two inputs we must construct a value in $C(m(t))$.

Suppressing the shared context, the elimination rule is

$$
\frac{c_z:C(z)\qquad c_m:\Pi_{t:S}(C(t)\to C(m(t)))}
     {R:\Pi_{s:S}C(s)}.
$$

Here $R=\mathsf{rec}_S(C,c_z,c_m)$. Its computation rules specify how the two introductions interact with elimination:

$$
R(z)\equiv c_z,\qquad R(m(t))\equiv c_m(t,R(t)).
$$

The recursive **input** $t$ has type $S$. The recursive **result** $R(t)$ has type $C(t)$. They may have completely different types. This is the extra ingredient missing from a case split that only exposes a constructor's fields.

## A constant motive computes a length

Take $C(s)=\mathrm{Nat}$ for all $s$, $c_z=0$ and $c_m(t,r)=\mathsf{succ}(r)$. Now expand the rules, starting with the outer constructor:

$$
R(m(m(z)))\equiv\mathsf{succ}(R(m(z)))
\equiv\mathsf{succ}(\mathsf{succ}(R(z)))\equiv 2.
$$

The step ignores the previous history but needs its computed length. The alternative definition $L$ uses structural recursion by matching on the same constructors. Its recursive call is on the immediate subhistory.

## A varying motive establishes agreement

Choose $C(t)$ to be the equation $R(t)=L(t)$. At $z$ both sides reduce to zero. In the step context we are given $t:S$ and $\mathit{ih}:R(t)=L(t)$. The next goal reduces to equality of their successors:

$$
\frac{\mathit{ih}:R(t)=L(t)}
     {\mathsf{congrArg}\;\mathsf{succ}\;\mathit{ih}:
       \mathsf{succ}(R(t))=\mathsf{succ}(L(t))}.
$$

The conclusion has exactly the required type after conversion. Applying the eliminator to these cases gives agreement for every history. This is the shape of induction. The systematic study of induction methods comes in Chapter 06.

## Inspect the generated recursor


```lean4
--8<-- "Part01/Chapter02/Lesson05/Examples.lean"
```

Lean generates `Steps.rec` when it accepts the inductive declaration. Read `motive` as $C$, `start` as $z$, and `more` as $m$. The printed motive ranges over `Sort`, so it can also express the equation used by `agree`.

In this pinned version the code generator does not directly compile this use of the custom recursor. We mark `viaRec` as `noncomputable` and retain `length` for execution. The recursor still has logical computation rules, as the proof demonstrates. This is a distinction between executable code generation and reduction while checking expressions.

**Common mistake.** A constructor builds a history. An eliminator consumes one. The step case may use the result for a smaller history, but may not assume the result for the very history being constructed.

## Exercises

Write the constructor expression for three steps. Which argument of the step case is a natural number for the length motive?

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Lean Language Reference, Inductive Types](https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/) describes generated recursors and their computation rules. Compare [Chapter 06](../../../part-02/chapter-06/index.md) for the later recursion syllabus.

[Chapter overview](../index.md)
