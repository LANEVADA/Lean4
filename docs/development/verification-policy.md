# Verification policy

For each declaration compare the informal statement with the elaborated type, including implicit parameters. Inspect `#check`, `#print` and `#print axioms` inside the declaring scope. Check source for unfinished terms. Run `lake env lean FILE`, `lake build MODULE` and `lake build` from the repository root with the actual source path and module name.

| Evidence | Decision |
| --- | --- |
| Independent derivation and edge cases | Mathematical correctness |
| Successful parsing, elaboration and compilation | Source and imports work |
| Accepted proof terms | Kernel verification relative to the environment |
| Transitive axiom report | Evaluate disclosed dependencies against assumptions |
| Human review of sequence, problems and answers | Pedagogical completeness |

Reject sorryAx and unapproved assumptions. Record propext, Classical.choice and Quot.sound separately. A dependency may belong to the chosen proof without being essential to the statement.

Award **Code Verified** only after specification, compilation, kernel and dependency checks pass. Award **Content Reviewed** only after human mathematical and pedagogical review. Both are required for completion. Record revision and invalidate affected checks after changes. Return to the [workflow](workflow.md).
