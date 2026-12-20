# Chapter 02 — Dependent Type Theory

[Textbook](../../../docs/part-01/chapter-02/index.md) · [Mastery test](../../../docs/part-01/chapter-02/test.md) · [Student workspace](../../../MyWork/Chapter02/MasteryTest.md)

**Code Verified** — yes for the official sources. **Content Reviewed** — pending independent review of all eight sections and the test.

| Section | Demonstrate mastery by |
| --- | --- |
| 2.1 | Building a simple typing tree and performing capture-avoiding substitution |
| 2.2 | Ordering a context and specializing a family |
| 2.3 | Deriving Π rules and recovering an ordinary arrow |
| 2.4 | Deriving Σ projections and the dependent case principle |
| 2.5 | Deriving recursion and induction from a motive |
| 2.6 | Computing universe levels and explaining predicativity |
| 2.7 | Abstracting a polymorphic higher-order function |
| 2.8 | Reconstructing implicit arguments and expected types |

## Reproduce the checks

Use the pinned checkout from the repository root in Bash. The default target does not include isolated chapters.

```bash
set -e
lake build
lake build Lean4Academy.Part01.Chapter02.Lesson0{1..8}.Solutions Lean4Academy.Part01.Chapter02.TestSolution
for file in Lean4Academy/Part01/Chapter02/{Lesson*/*.lean,Test*.lean}; do
  lake env lean "$file"
done
.venv/bin/mkdocs build --strict
```

All 26 chapter files compiled. The 19 theorems, 39 definitions and two inductive declarations reported no axiom dependencies. The direct recursor in 2.5 is marked noncomputable for code generation. Its agreement with the structurally recursive implementation is proved. The examples use Lean's basic environment and require no additional packages.

Test questions 3, 4 and 8 each require an implementation and a proof. The six named student holes are intentionally excluded from the official build. Follow the [template checks](../../../MyWork/README.md) in a clean authoring checkout.

## Review handoff

Review the paper rules, side conditions, level conventions and translations to Lean independently. In particular check the model of predicativity in 2.6 and the simplified elaboration rules in 2.8. No claim is made that compiling the examples verifies the metatheory. Record reviewer, revision and date on approval.
