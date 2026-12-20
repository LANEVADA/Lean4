# Chapter 00 — Introduction to Formal Mathematics

Can you tell the difference between a program that returns the right number and a proof that a rule works for every number? By the end of this chapter you will write both, inspect their output and explain what a checker can certify.

## How to study

Start with ordinary arithmetic and equality. For the hands-on work, follow the [setup guide](../installation.md) and open the repository root. Lean 4.37.1 and Mathlib v4.37.1 are the reference environment. No prior Lean programming is assumed.

For each section, predict the result on paper, run the example, then solve all three exercises before opening the solutions. The first two questions check reasoning. The third asks for a formal proof. Finish with the [mastery test](test.md).

| Section | Practice | Check |
| --- | --- | --- |
| [0.1 Mathematical Proofs and Formal Mathematics](lesson-01/index.md) | [Exercises](lesson-01/exercises.md) | [Solutions](lesson-01/solutions.md) |
| [0.2 Theorem Provers and Proof Assistants](lesson-02/index.md) | [Exercises](lesson-02/exercises.md) | [Solutions](lesson-02/solutions.md) |
| [0.3 Lean 4 Architecture](lesson-03/index.md) | [Exercises](lesson-03/exercises.md) | [Solutions](lesson-03/solutions.md) |
| [0.4 Lean, Elan, Lake and Mathlib](lesson-04/index.md) | [Exercises](lesson-04/exercises.md) | [Solutions](lesson-04/solutions.md) |
| [0.5 Basic Lean Workflow](lesson-05/index.md) | [Exercises](lesson-05/exercises.md) | [Solutions](lesson-05/solutions.md) |
| [0.6 First Formal Definitions and Theorems](lesson-06/index.md) | [Exercises](lesson-06/exercises.md) | [Solutions](lesson-06/solutions.md) |

## Read the code

Each example is the complete source of a checked file. Its first lines organize names. The module header selects Lean's module system. An import makes earlier declarations available. A public import passes that access on to readers of the module. The public section and exposure annotation let later files use the declarations and compute with definitions. The namespace keeps names from different sections distinct. Concentrate first on the lines beginning with `def` or `theorem`.

Run `lake build Lean4Academy.Chapter00.Lesson01.Exercises` to build the first example and exercise without loading the solution. Use `lake env lean Lean4Academy/Chapter00/Lesson01/Examples.lean` for the source diagnostics. Substitute the two-digit lesson number as you progress. In a scratch file, place imports first and use the full lesson namespace or open it before referring to `task`.

## Try a proof on your own

Build the relevant exercise module before using it. For 0.1, save the following in a new scratch file at the project root. These commands inspect the target without importing its answer.

```lean4
import Lean4Academy.Chapter00.Lesson01.Exercises
open Lean4Academy.Chapter00.Lesson01
#print task
```

Below the inspection commands, start a declaration with `theorem attempt : task := by`. Indent each following proof step by two spaces. The symbol $\forall$ in the printed definition means “for every.” Use `intro n` to name an arbitrary input, then look at the goal and choose a rule from the example. A chain of arrows allows you to introduce hypotheses in order. Finish with `#print axioms attempt` on a new unindented line. Run `lake env lean Scratch.lean` if you named the file Scratch.lean.

When a diagnostic appears, find the first line that Lean could not check. Compare your goal with what your last step supplies. Keep the exercise target unchanged. Try again before consulting the worked solution.

## How to tell when you are ready

For each section, explain the example without running it, find a case that breaks an overstrong claim, then check your own proof. If a check fails, write down the first diagnostic and the smallest change that fixes it. Use the [test](test.md) to check whether you can do this with a new specification.

## What has been checked?

The Lean blocks verify specific declarations under the pinned environment. Explanations, counterexamples in prose and analogies are informal arguments subject to independent review. The kernel checks proof terms. The axiom report lists foundational dependencies. Neither determines whether a model faithfully captures a real situation.

**Code Verified** — yes for all six sections and the formal test. **Content Reviewed** — pending one independent review of the complete chapter.

[Part I](../part-01/index.md) · [Curriculum](../curriculum.md)
