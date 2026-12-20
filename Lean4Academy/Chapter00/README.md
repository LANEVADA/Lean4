# Chapter 00 — Introduction to Formal Mathematics

[Start the textbook](../../docs/chapter-00/index.md) · [Mastery test](../../docs/chapter-00/test.md)

**Chapter status** — ready for consolidated academic review. **Code Verified** — yes. **Content Reviewed** — pending. No progression decision has been made.

## Learning objectives and status

| Section | You should be able to | Code Verified | Content Reviewed |
| --- | --- | --- | --- |
| 0.1 | Separate an instance from a universal proof | Yes | Pending |
| 0.2 | Select a rule from the context and goal | Yes | Pending |
| 0.3 | Distinguish elaboration, execution and kernel checking | Yes | Pending |
| 0.4 | Diagnose toolchain, library and package issues | Yes | Pending |
| 0.5 | Check a module and repair a proof without changing its claim | Yes | Pending |
| 0.6 | Define a function and test the strength of its specification | Yes | Pending |

All six exercises with formal targets and the final test use named propositions. Each Solutions module imports its Exercises module and proves exactly its task. TestSolution imports Test and checks both the comparison proof and a new implementation against the packing specification. The remaining questions require written reasoning. Finish all exercises and the test before advancing.

## Reproduce from the repository root

Use the [pinned project environment](../../docs/installation.md). The default target does not include these isolated modules. In Bash, run the following commands.

```bash
set -e
lake build
lake build Lean4Academy.Chapter00.Lesson0{1..6}.Solutions Lean4Academy.Chapter00.TestSolution
for file in Lean4Academy/Chapter00/{Lesson*/*.lean,Test*.lean}; do
  lake env lean "$file"
done
.venv/bin/mkdocs build --strict
```

Inspect the types, printed terms and axiom reports in the diagnostics. All 20 files compiled. The 16 theorem and 11 definition reports showed no axiom dependencies. The independent zero proof uses computation before inspecting the library statement. Lesson04's exercise explicitly reuses the local theorem.

## Review handoff

Reviewers should compare each target to the informal argument, check the counterexamples and assess whether the exercises and final test can be solved from the text. Record the reviewer, date and revision when signing off. Independent review of mathematical correctness and pedagogy remains open. See the [verification policy](../../docs/development/verification-policy.md).
