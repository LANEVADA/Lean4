# Chapter 01 — Lean 4 Language Fundamentals

A program can charge the wrong fee, lose a negative balance or confuse a box with a crate while remaining perfectly well typed. In this chapter you will learn to write small functions and specify exactly what their results should mean.

## Learning objectives

By the end you should be able to predict how Lean groups an expression, design a function with explicit parameters, select a type that preserves the information you need, and check a definition against a precise claim. You will also practice splitting cases, organizing names across files and explaining where an inferred type came from.

Start after the [Chapter 00 mastery test](../../chapter-00/test.md). You will use natural numbers, basic equality and proof by computation. No previous experience with functional programming is required.

## Study sequence

| Read | Practice | Review |
| --- | --- | --- |
| [1.1 Expressions and Basic Syntax](lesson-01/index.md) | [Exercises](lesson-01/exercises.md) | [Solutions](lesson-01/solutions.md) |
| [1.2 Definitions and Functions](lesson-02/index.md) | [Exercises](lesson-02/exercises.md) | [Solutions](lesson-02/solutions.md) |
| [1.3 Types and Type Annotations](lesson-03/index.md) | [Exercises](lesson-03/exercises.md) | [Solutions](lesson-03/solutions.md) |
| [1.4 Lambda Expressions and Function Application](lesson-04/index.md) | [Exercises](lesson-04/exercises.md) | [Solutions](lesson-04/solutions.md) |
| [1.5 Pattern Matching](lesson-05/index.md) | [Exercises](lesson-05/exercises.md) | [Solutions](lesson-05/solutions.md) |
| [1.6 Inductive Data Types](lesson-06/index.md) | [Exercises](lesson-06/exercises.md) | [Solutions](lesson-06/solutions.md) |
| [1.7 Namespaces and Modules](lesson-07/index.md) | [Exercises](lesson-07/exercises.md) | [Solutions](lesson-07/solutions.md) |
| [1.8 Type Inference and Elaboration](lesson-08/index.md) | [Exercises](lesson-08/exercises.md) | [Solutions](lesson-08/solutions.md) |

## Practice workflow

1. From the [configured checkout](../../installation.md), read the declarations between the namespace lines. Predict every evaluation before running the file.
2. For 1.1 run `lake env lean Lean4Academy/Part01/Chapter01/Lesson01/Examples.lean`. Compare predictions with output. Substitute the lesson number for later sections.
3. Build the exercise module using the command on its page. In a fresh scratch file import only that exercise module and open its namespace. For example, begin 1.1 with the following lines.

```lean4
import Lean4Academy.Part01.Chapter01.Lesson01.Exercises
open Lean4Academy.Part01.Chapter01.Lesson01
#print task
```

For 1.1 your proof has type `task`. In later sections `task` takes a candidate function. Define your function first, then give a theorem whose type is `task` applied to its name. Read $∀$ as “for every” and `∧` as “and.” Use `intro` for arbitrary inputs and `rfl` when both sides compute to the same expression.

Check the scratch file with `lake env lean Scratch.lean`. Inspect your theorem with `#print` and `#print axioms`. Compare your reasoning with the separate solution, keeping the original target fixed. A passing evaluation checks one input. A kernel-accepted proof establishes the stated claim within its assumptions. The written explanation still needs review.

## Completion

Finish the 24 exercises and the [eight-item mastery test](test.md) before advancing. The [answer key](test-solutions.md) includes the checked implementations. Keep personal answers private.

**Code Verified** — yes for the official examples and proofs. **Content Reviewed** — pending independent academic review.

[Part I](../index.md) · [Approved curriculum](../../curriculum.md)
