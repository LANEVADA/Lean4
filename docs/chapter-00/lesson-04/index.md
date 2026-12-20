# 0.4 Lean, Elan, Lake and Mathlib

## Learning objectives

Identify the tool responsible for an installation, dependency or proof error. Reproduce the project environment and separate a local argument from a library comparison.

**Starting point.** Know how to open a terminal in the repository root. Read the [setup guide](../../installation.md) first if you need a local environment. Two readers can paste identical source into different projects and see different results. What else must match?

## Four roles

| Component | Responsibility | Evidence in this repository |
| --- | --- | --- |
| Elan | Selects a Lean toolchain for the current directory | `lean-toolchain` |
| Lean | Elaborates source and checks declarations | Output of `lean --version` and proof diagnostics |
| Lake | Organizes targets, dependency resolution and build order | `lakefile.toml` and `lake-manifest.json` |
| Mathlib | Supplies mathematical definitions, notation and results | The package at `.lake/packages/mathlib` |

A **toolchain** is a particular distribution of Lean and its tools. A **package** groups code and build configuration. A **module** is a unit of Lean source imported by name. The project declares a Mathlib release in the Lake configuration. The manifest records the resolved revisions, including those of dependencies of Mathlib.

## Reproduce before debugging

From the project root, run these read-only checks in an already provisioned checkout.

```sh
cat lean-toolchain
lean --version
lake --version
git -C .lake/packages/mathlib rev-parse HEAD
```

Look for Lean 4.37.1 and Mathlib v4.37.1 at `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. Lake supplies the import search environment when you run `lake env lean`. A downloaded compiled module saves build time. Its presence alone says nothing about the truth of a new claim.

## Locate a problem before changing the environment

| First symptom | First check |
| --- | --- |
| Unexpected Lean version | Check the working directory and the selected toolchain. |
| The Mathlib import fails | Check the package revision and whether Lake can find its compiled modules. |
| Lean reports a mismatch at a proof step | Compare the supplied expression with the expected type. |

Once the version and revision match, run `lake env lean Lean4Academy/Chapter00/Lesson04/Examples.lean`. Look for a natural-number equality and a function from real numbers to real numbers in the output.

## What does an import contribute?

For any natural number, addition of zero makes no successor steps. The result is the starting number. We can check that argument by reduction, then inspect the library's statement.

```lean4
--8<-- "Chapter00/Lesson04/Examples.lean"
```

The body of `localZero` uses reflexivity. Afterward, `#check Nat.add_zero` displays the existing theorem with the same mathematical content. That theorem is already available in Lean's basic environment. The name `Real.sqrt` demonstrates access to Mathlib's real-number infrastructure. Reading its type tells us its domain and codomain, not a law about square roots.

## Counterexample and misconception

Two checkouts can have identical `lean-toolchain` files while only one declares Mathlib. Both can check elementary natural arithmetic. Only the checkout with accessible Mathlib modules can be expected to resolve this import. Conversely, a rejected proof in a file whose imports completed is not by itself evidence of a package problem.

**Takeaway.** Diagnose the earliest failure. Check directory and toolchain first, then imports, then the mathematical goal.

## Exercises

**1.** Which file records a resolved Git revision, and which selects Lean?

[Work through all three problems](exercises.md) · [Check your solutions](solutions.md)

## References and further reading

[Lean Language Reference, Build Tools and Distribution](https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/) covers project tooling. See [Chapter 01](../../part-01/chapter-01/index.md) for modules and [Chapter 07](../../part-02/chapter-07/index.md) for Mathlib organization.

[Chapter overview](../index.md)
