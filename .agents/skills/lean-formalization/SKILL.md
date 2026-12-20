---
name: lean-formalization
description: Use when translating a definition, theorem or exercise into Lean 4 or repairing a proof while preserving its mathematical specification.
---
# lean-formalization

Use when translating a definition, theorem or exercise into Lean 4 or repairing a proof while preserving its mathematical specification. Follow the approved batch and root AGENTS.md.

## Workflow
1. Record the source statement and translate each binder, domain, instance and conclusion. Stop on ambiguous or altered assumptions.
2. Check lean-toolchain and the Mathlib revision. Search .lake/packages/mathlib/Mathlib with rg. Inspect candidate signatures with #check and definitions with #print.
3. Choose imports and a matching namespace. Check coercions and implicit arguments. Keep exercise propositions separate from solution proofs.
4. Implement a complete term or tactic proof. Prefer transparent steps when teaching computation. Explain any automation and compare the resulting type with the original.
5. Run proof-auditing on the declarations. Verify downstream imports.

## Verification
Run git -C .lake/packages/mathlib rev-parse HEAD, lake env lean FILE, lake build MODULE and lake build. Inspect #print axioms NAME. Replace FILE, MODULE and NAME with actual targets as applicable.

## Output
Report statement mapping, file and namespace, selected lemmas, commands, diagnostics, kernel result and dependencies per theorem.

## Common failures
Check unintended typeclass restrictions, truncated subtraction and quantifier order. Fix the proof without weakening the goal.
