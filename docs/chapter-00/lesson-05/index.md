# 0.5 Basic Lean Workflow

## Learning objectives

Run a single file and a project build, interpret a goal and its context, and repair a proof while preserving the theorem statement.

**Starting point.** You need a configured checkout and the idea that equal quantities are interchangeable. A sensor comparison arrives as $x=y$ while a later step asks for $y=x$. The same two names occur. Why might copying the evidence fail?

## Describe the gap first

A proof state records the available data, the **hypotheses** taken as given, and the **target** still to be justified. In a Lean editor, inspect the state at the start of a tactic block. Here is a simplified display.

```text
x y : Nat
h : x = y
⊢ y = x
```

Read the turnstile as “the goal is.” The hypothesis is directional as a written expression. The two variables are arbitrary, so the checker cannot compute them to a common numeral. We need a rule that converts evidence in one direction into evidence in the other.

**Paper derivation.** Start with the reflexive equality $x=x$. Use $x=y$ to replace the first occurrence of $x$ by $y$. This gives $y=x$. This reasoning is called symmetry of equality.

## Run a complete example

```lean4
--8<-- "Chapter00/Lesson05/Examples.lean"
```

`Eq.symm` implements the symmetry rule. Applying it to `h` produces the required direction. The instruction `exact` closes the goal with that proof. Compare the type shown by `#check` with the body shown by `#print`. The final command asks which axioms the declaration depends on.

## A repeatable editing loop

From the repository root run the following commands.

```sh
lake env lean Lean4Academy/Chapter00/Lesson05/Examples.lean
lake build Lean4Academy.Chapter00.Lesson05.Examples
lake build
```

The first command processes the source and displays diagnostics. The second builds the named module, using dots instead of path separators. The last builds the default targets. This project's default root does not import every lesson, so the explicit check matters.

To practice debugging, copy the example to a scratch file. Replace the expression following `exact` with just `h`. Predict the expected and supplied types. Run Lean on the copy, read the first diagnostic, restore the symmetry step and rerun. Keep the proposition fixed throughout.

The first diagnostic from this experiment on Lean 4.37.1 reads, with the location omitted,

```text
error: Type mismatch
  h
has type
  x = y
but is expected to have type
  y = x
```

Read the last equation first. It gives the destination. The earlier equation tells you what you supplied. Because exactly the endpoints changed places, symmetry is the appropriate repair. Lean may continue to print information after an error while recovering. Only accept the repaired file after the command succeeds.

## Counterexample and misconception

With $x=3$ and $y=3$ both equations compute to the same thing. That special case hides the difference between a variable and a known numeral. For arbitrary $x,y$, a hypothesis equating them does not make their names interchangeable by computation. If you drop the hypothesis entirely, $x=0,y=1$ refutes the claim.

**Takeaway.** A useful diagnostic tells you what you have and what you need. Write both down before changing a proof.

## Exercises

**1.** Why can the default build pass even if your scratch file has errors?

[Work through all three problems](exercises.md) · [Check your solutions](solutions.md)

## References and further reading

[Interacting with Lean](https://lean-lang.org/theorem_proving_in_lean4/Interacting-with-Lean/) explains inspection commands. See [Chapter 04](../../part-01/chapter-04/index.md) for conversion and [Chapter 05](../../part-02/chapter-05/index.md) for tactic states.

[Chapter overview](../index.md)
