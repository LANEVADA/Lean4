# Batch workflow

1. Read root AGENTS.md for the authorized scope and mandatory stops. Check Git status. ChatGPT drafts a proposal and the human reviewer approves a batch.
2. Codex completes authorized work through the milestone. Invoke `$lesson-authoring` for exposition, `$lean-formalization` for translation or `$proof-auditing` for review. Their instructions live under .agents/skills.
3. Follow the [verification policy](verification-policy.md). Run the local website build and check navigation, formulas and included code.
4. Report paths, commands, results, warnings, unresolved review questions and Git status. Wait for the reviewer before the next batch. Do not publish.

For a new lesson use the [template](lesson-template.md) and [path conventions](architecture.md).
