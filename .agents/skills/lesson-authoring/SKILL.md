---
name: lesson-authoring
description: Use when drafting or revising a Lean4 Academy mathematical lesson, worked examples, exercises or explained solutions.
---
# lesson-authoring

Use when drafting or revising a Lean4 Academy mathematical lesson, worked examples, exercises or explained solutions. Follow the approved batch and root AGENTS.md.

## Workflow
1. Read AGENTS.md and docs/development/lesson-template.md. Identify the approved topic, prerequisites and learning outcomes.
2. Build the argument from definitions. State domains and assumptions, justify each derivation, test boundary cases and identify likely misconceptions.
3. Pair each worked derivation with a compiled example. Explain elaboration, term construction and the limits of automation. Use lean-formalization for translation.
4. Write graduated exercises with exact specifications. Keep complete solutions and explanations separate. Check that learners have seen every prerequisite.
5. Update navigation and links. Compare rendered mathematics and snippets with the formal source. Request human review of correctness and pedagogy.

## Verification
Run lake build MODULE for each example, exercise and solution, then lake build and .venv/bin/mkdocs build --strict. Use proof-auditing for each theorem. Replace FILE, MODULE and NAME with actual targets as applicable.

## Output
Report paths, objectives covered, exercise-to-solution mapping, proof evidence, rendering issues and the two independent completion flags.

## Common failures
Watch for circular explanations, imported answers, stale snippets and missing cases. Leave affected criteria pending.
