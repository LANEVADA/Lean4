# 2.1 Simply Typed Lambda Calculus

## Learning objectives

Read a typing judgment, build a derivation tree for composition, and distinguish syntactic reduction from interpretation.

**Starting point.** Use the lambda notation of [1.4](../../chapter-01/lesson-04/index.md). Given a sensor reading, a calibration function and a display function, can we tell whether the pipeline fits together before seeing any reading?

## A small language with precise boundaries

Fix a collection of base type symbols $o$. In the simply typed lambda calculus (STLC), generate types and raw terms by the grammars

$$
A,B ::= o \mid A\to B
\qquad
t,u ::= x \mid \lambda x:A.\,t \mid t\,u.
$$

Here $x$ ranges over variable names. Each grammar describes finite syntax trees. Arrows associate to the right, application to the left, and a lambda binds its variable throughout its body. In $\lambda x:A.\,f\,x$, $x$ is bound and $f$ is free. Consistently renaming a bound variable to a fresh name preserves the binding structure.

A raw expression can be grammatical yet ill typed. To assign a type we need a **context** $\Gamma$, a list of distinct variables with their types. Write $\Gamma\vdash t:A$ for the judgment that $t$ has type $A$ under those declarations. A judgment is a claim made in our description of the calculus. A proposition inside Lean, for example $3=3$, is itself an expression. We will study propositions in Chapter 03.

## Derive an arrow

Write $\Gamma\vdash A\;\mathsf{type}$ when $A$ is a well-formed type. Base types are assumed well formed. Read the premises above each bar as sufficient evidence for the conclusion below it. Here and below contexts are well formed and newly bound names are fresh.

$$
\frac{\Gamma\vdash A\;\mathsf{type}\quad\Gamma\vdash B\;\mathsf{type}}
     {\Gamma\vdash A\to B\;\mathsf{type}}
\qquad
\frac{x:A\in\Gamma}{\Gamma\vdash x:A}
$$

Formation tells us which function types we may write. The variable rule lets us use a declaration in scope. To **introduce** a function, derive its body with an extra input. To **eliminate** a function, supply an argument of its domain.

$$
\frac{\Gamma,x:A\vdash t:B}{\Gamma\vdash\lambda x:A.\,t:A\to B}
\qquad
\frac{\Gamma\vdash f:A\to B\quad\Gamma\vdash a:A}{\Gamma\vdash f\,a:B}
$$

In this simple grammar $B$ cannot mention $x$. That restriction will matter when a measurement determines the allowed result type.

## Worked derivation and computation

Let $\Gamma=(f:A\to B,g:B\to C)$ and $\Delta=\Gamma,x:A$. The leaves below follow by variable lookup. Each application consumes exactly one arrow.

$$
\frac{
 \frac{\Delta\vdash g:B\to C\qquad
   \frac{\Delta\vdash f:A\to B\quad\Delta\vdash x:A}
        {\Delta\vdash f\,x:B}}
      {\Delta\vdash g\,(f\,x):C}
}{\Gamma\vdash\lambda x:A.\,g\,(f\,x):A\to C}
$$

The last inference discharges $x$ while $f,g$ stay free in the term. The computation rule for an introduced function is **β-reduction**:

$$
(\lambda x:A.\,t)\,a\longrightarrow_\beta t[a/x].
$$

Substitute for free occurrences of $x$, renaming inner binders to avoid capturing variables of $a$. Applied to the derived function this gives $g(f(a))$. The typing derivation survives because a term of type $A$ replaces a variable declared at $A$.

## Syntax, semantics and Lean

For one set interpretation, choose a set for each base type and interpret arrows by sets of functions. An environment assigns a suitable value to each free variable. Application then means evaluating a function at an argument. The syntax tree stays fixed when you change the assigned functions, but the resulting value may change. A reduction is a rewrite of syntax, whereas this interpretation explains what the syntax denotes.


```lean4
--8<-- "Part01/Chapter02/Lesson01/Examples.lean"
```

Lean's `variable` declarations let us present $A,B,C$ as parameters. Ordinary STLC treats the types as fixed. The Lean declaration additionally abstracts over them. Read the call at three natural-number types first: increment 3 to 4, then double to obtain 8. The theorem checks the computation law for arbitrary suitable functions.

**Common mistake.** Swapping the functions can still work when all three types are `Nat`. With distinct base types, $g\,x$ demands $B$ where $x$ supplies $A$. A successful numerical example can hide this mismatch.

## Exercises

Which variables are free in $\lambda x:A.\,g\,(f\,x)$?

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Software Foundations, STLC](https://softwarefoundations.cis.upenn.edu/plf-current/Stlc.html) develops a related calculus with Booleans. Compare its object language with [Lean functions](https://lean-lang.org/doc/reference/latest/The-Type-System/Functions/).

[Chapter overview](../index.md)
