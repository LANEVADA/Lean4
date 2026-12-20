# Chapter 02 — Dependent Type Theory

A switch reports a Boolean. A meter reports a natural number. A receiver that knows the channel should know which operations make sense on the reading. How can one function return a value whose **type** follows the input? How can one packet carry both pieces of information without admitting an invalid combination?

We start with a calculus in which the result type is fixed. Then we change one rule at a time. By the mastery test you will derive a type for that receiver, implement it in Lean and explain how the checker knows what it returns.

## Before you start

Complete the [Chapter 01 mastery test](../chapter-01/test.md). You should be comfortable reading nested applications, anonymous functions, constructor patterns and annotations. You need no previous formal logic course. Read each displayed rule twice. First work downward from the premises to the conclusion. Then cover the premises and ask what would justify the conclusion.

## Study sequence

| Section | Practice | Review |
| --- | --- | --- |
| [2.1 Simply Typed Lambda Calculus](lesson-01/index.md) | [Exercises](lesson-01/exercises.md) | [Solutions](lesson-01/solutions.md) |
| [2.2 Dependent Types](lesson-02/index.md) | [Exercises](lesson-02/exercises.md) | [Solutions](lesson-02/solutions.md) |
| [2.3 Π-types and Dependent Functions](lesson-03/index.md) | [Exercises](lesson-03/exercises.md) | [Solutions](lesson-03/solutions.md) |
| [2.4 Σ-types and Dependent Pairs](lesson-04/index.md) | [Exercises](lesson-04/exercises.md) | [Solutions](lesson-04/solutions.md) |
| [2.5 Inductive Types and Their Eliminators](lesson-05/index.md) | [Exercises](lesson-05/exercises.md) | [Solutions](lesson-05/solutions.md) |
| [2.6 Universes and Universe Hierarchy](lesson-06/index.md) | [Exercises](lesson-06/exercises.md) | [Solutions](lesson-06/solutions.md) |
| [2.7 Polymorphism and Higher-order Types](lesson-07/index.md) | [Exercises](lesson-07/exercises.md) | [Solutions](lesson-07/solutions.md) |
| [2.8 Type Inference and Typing Judgments](lesson-08/index.md) | [Exercises](lesson-08/exercises.md) | [Solutions](lesson-08/solutions.md) |

## Notation and scope

| Paper | Reading | Lean counterpart |
| --- | --- | --- |
| $Γ ⊢ t : A$ | Under context $Γ$, the term $t$ has type $A$ | Local declarations and a type check |
| $Γ,x:A$ | Extend the context by a fresh variable | A binder or section variable |
| $B(a)$ | Family at an index | `B a` |
| $Π_{x:A}B(x)$ | A result in the right fiber for every input | `(x : A) → B x` |
| $Σ_{x:A}B(x)$ | One index with a matching term | `Sigma B` |
| $t ≡ u$ | Definitional equality | Computation and conversion |
| $t = u$ | An equality proposition | A claim requiring a proof |

We use a small calculus to expose the rules. A derivation on paper concerns that calculus. The Lean examples check concrete instances and constructions. They do not formalize the entire calculus or prove its metatheory. The detailed logical reading of propositions and the implementation of kernel checking belong to Chapters 03 and 04.

## Practice workflow

1. Reconstruct the worked derivation. Label each use of lookup, context extension, substitution or conversion. Mark where a symbol becomes bound.
2. From the repository root build `lake build Lean4Academy.Part01.Chapter02.Lesson01.Examples`, then run `lake env lean Lean4Academy/Part01/Chapter02/Lesson01/Examples.lean`. Change the lesson number as you progress. Building first makes imported lessons available.
3. Answer the basic and intermediate questions on paper. For the advanced task, build the indicated Exercises module and work in a fresh scratch file. Import only the exercise module and open the listed namespaces. Define the requested candidate and give a theorem with the exact target. Use `lake env lean Scratch.lean` and inspect the type, proof and axiom report before comparing with the answer.
4. Complete all 24 problems and the [mastery test](test.md) before advancing. Use the [separate answer key](test-solutions.md) to identify any inference you still cannot justify.

**Code Verified** — yes for the official files. **Content Reviewed** — pending independent academic review.

[Part I](../index.md) · [Curriculum](../../curriculum.md)
