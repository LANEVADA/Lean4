# Batch workflow

1. Check the branch and working tree. Preserve local changes. Switch to develop if needed, run `git pull --ff-only origin develop` and confirm a clean tree before editing. Reserve main for reviewed work.
2. Read root AGENTS.md for the approved scope and mandatory stops. Codex implements the batch. Invoke `$lesson-authoring` for exposition, `$lean-formalization` for translation or `$proof-auditing` for review.
3. Follow the [verification policy](verification-policy.md). Build the website strictly and check navigation, formulas and included code. Record reproducible evidence and limitations in the batch report and update CHANGELOG.md.
4. Review the complete diff, including new files. Inspect the staged snapshot for secrets, generated outputs and unnecessary binaries. Commit only the finished, checked batch on develop. Push only with explicit confirmation of the repository URL, visibility and authorization. Verify the remote revision.
5. ChatGPT independently reviews the GitHub commit. The human reviewer decides approval, including mathematical and pedagogical sign-off. Wait for the next approved batch. Merging and site deployment require separate authorization.

## Continuous integration

GitHub Actions CI is planned for the next quality-assurance batch. No workflows are implemented yet. Run the [verification checks](verification-policy.md) locally before committing.

See the [Batch A report](reports/batch-a.md), [lesson template](lesson-template.md) and [path conventions](architecture.md).
