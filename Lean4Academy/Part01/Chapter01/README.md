# Chapter 01 — Lean 4 Language Fundamentals

[Textbook](../../../docs/part-01/chapter-01/index.md) · [Test](../../../docs/part-01/chapter-01/test.md) · [Student workspace](../../../MyWork/Chapter01/MasteryTest.md)

**Code Verified** — yes for official sources. **Content Reviewed** — pending independent mathematical and pedagogical review for all eight sections and the test.

| Lesson | Learning objective |
| --- | --- |
| 1.1 | Parse grouped expressions and distinguish commands |
| 1.2 | Define and evaluate functions with explicit parameters |
| 1.3 | Choose annotations that preserve the intended arithmetic |
| 1.4 | Trace lambdas, function arguments and partial application |
| 1.5 | Match every constructor and justify branch behavior |
| 1.6 | Model fields and alternatives with structures and inductive types |
| 1.7 | Resolve names across namespaces and imported modules |
| 1.8 | Trace implicit arguments and expected types |

## Verification

From the project root with the pinned toolchain, run in Bash:

```bash
set -e
lake build
lake build Lean4Academy.Part01.Chapter01.Lesson0{1..8}.Solutions Lean4Academy.Part01.Chapter01.TestSolution
for file in Lean4Academy/Part01/Chapter01/{Lesson*/*.lean,Test*.lean}; do
  lake env lean "$file"
done
.venv/bin/mkdocs build --strict
```

The chapter modules use Lean's basic environment. The project retains Mathlib v4.37.1. Explicit targets cover files outside the default root import graph. All 26 files compiled. The 52 named declaration reports showed no axiom dependencies. The anonymous example in 1.1 is checked during compilation.

Test items 2, 4 and 6 require both implementations and proofs. Build Test before opening the student file. Its six named holes are intentional. See [template checks](../../../MyWork/README.md) for clean-checkout validation.

## Review handoff

Check the informal models against the formal targets, especially natural subtraction, case coverage and the interpretation of a parcel count in the test. Check that each question can be solved before reading the answer. Record reviewer, revision and date when approved.
