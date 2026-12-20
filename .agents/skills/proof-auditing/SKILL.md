---
name: proof-auditing
description: Use when reviewing Lean theorem statements, inspecting proof terms, checking kernel acceptance or auditing axioms and unfinished proofs.
---
# proof-auditing

Use when reviewing Lean theorem statements, inspecting proof terms, checking kernel acceptance or auditing axioms and unfinished proofs. Follow the approved batch and root AGENTS.md.

## Workflow
1. Independently reconstruct the informal claim. Compare binders, domains, hidden instances and conclusion with #check NAME. Review mathematical reasoning and edge cases.
2. Inspect #print NAME in its declaring scope. Trace generated helpers and imports. Confirm the target module is included explicitly.
3. Compile and record kernel acceptance separately from source checks. Inspect every #print axioms NAME result, including transitive dependencies and solution proofs.
4. Flag sorryAx and unapproved assumptions. Document propext, Classical.choice and Quot.sound individually. Compare alternative proofs before discussing necessity.
5. Review exercises against solutions and identify open human review questions.

## Verification
Run rg -n '\b(sorry|admit|axiom|sorryAx)\b' Lean4Academy Lean4Academy.lean, lake env lean FILE, lake build MODULE and lake build. Inspect matches manually. Search alone cannot certify proofs. Replace FILE, MODULE and NAME with actual targets as applicable.

## Output
Provide a row per declaration with statement fidelity, elaboration, kernel result, exact dependency set, policy verdict and remaining mathematical or pedagogical concerns.

## Common failures
Avoid treating comments as proof holes, a cached root build as isolated coverage, or an empty audit as proof of informal correctness.
