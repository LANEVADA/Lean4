# Lean4 Academy

Build a theory-first textbook in which mathematics and Lean programming receive equal care. Develop definitions, derivations and proofs before relying on automation. Distinguish computation, propositional equality, and formal proof. Explain prerequisites, notation and foundational choices.

## Roles and authority

- ChatGPT independently reviews the exact GitHub revision, checks specifications and evidence, and reports findings. GitHub is the shared source of truth.
- Codex implements the approved batch, preserves specifications and user work, tests actual artifacts and reports evidence and limitations. Never claim human review.
- The human reviewer approves batches, resolves scope and mathematical questions, and signs off on correctness and pedagogy for a specific revision.

Work from the repository root. Inspect the working tree before editing. Complete ordinary non-destructive tasks in the approved batch autonomously, including local dependency installation, configuration, Skills, documentation and checks. Explain important commands before running them. Report once at the milestone and wait for approval of the next batch. A template or Skill grants no extra authority.

Stop immediately and report the blocker before any required change to Lean, Elan or Mathlib versions, global configuration, destructive operation or user data deletion, credential access, action outside the workspace, or out-of-batch work. Never create a remote. Follow the collaboration rules below for staging, commits and pushes. Website publication requires separate explicit authorization. Stop if work requires changing an established statement, weakening a theorem, adding hypotheses, introducing sorry, admit, custom axioms or unapproved foundational assumptions. Never bypass a restriction. Preserve unrelated edits.

## GitHub collaboration

Work on develop. Reserve main for stable work reviewed at the exact revision. Never merge unreviewed changes into main. For an empty repository start on develop and defer creation of main until a reviewed revision is available. Do not merge or promote without approval.

1. Inspect branch, status, tracked paths and remote names. Switch to develop if needed, run git pull --ff-only origin develop and verify a clean tree before editing. Preserve pre-existing work and staging. Never commit or push during an unfinished batch. If remote configuration, authentication or permissions required for delivery are missing, stop delivery and report the exact issue. The user configures the remote. Do not read credential files or print secrets.
2. At the end of each approved development batch, run the relevant tests and Lean builds below. Keep reproduction commands, source, pinned inputs, known limitations and applicable review evidence in repository documentation so ChatGPT can review without execution logs.
3. Review git diff, git diff --cached and every untracked candidate in full. Check generated paths and secret exposure, including already tracked files. Use git check-ignore -v --no-index for path rules. Stop on unsafe material or unclear ownership. Never delete user files or include unrelated staged work.
4. Once checks pass and the batch is complete, verify develop, stage only approved paths, inspect the complete staged diff and run git diff --cached --check. Create a descriptive batch commit on develop. Never amend or rewrite existing history automatically.
5. Push only to the existing GitHub remote after the user explicitly confirms its URL, repository visibility and push authorization. Verify the destination matches, then push develop explicitly without force. Never infer permission from a configured remote. Do not publish anything else.
6. After a push verify the remote develop revision. Report repository URL, branch, full commit hash and link, changed files, builds and tests, known issues and recommended independent review points. Keep human sign-off separate from ChatGPT findings and automated evidence.

## Curriculum authority

CURRICULUM.md is the single authoritative curriculum source. Codex implements approved decisions and must never independently redesign the curriculum. Do not rename, merge, remove or renumber chapters or sections without explicit approval. Keep docs/curriculum.md, navigation and placeholders synchronized with the source. Provide exercises, separate solutions and comprehensive tests for every chapter. Require completion of exercises and tests before advancing. Give precise assumptions, examples and appropriate counterexamples for important definitions.

State precise assumptions and derive important mathematical claims from definitions and established foundational results. During independent derivation do not use the corresponding Mathlib theorem, even indirectly. After independent formalization, compare Mathlib definitions, statements and proof architecture. Label library reuse separately. Compile and formally audit all Lean code. Never use sorry, admit or unauthorized axioms in completed solutions. Every substantive lesson requires independent mathematical review. Code Verified and Content Reviewed remain independent.

## Reproducibility and proof integrity

Keep leanprover/lean4:v4.37.1 and Mathlib v4.37.1 at 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. Preserve lean-toolchain, lakefile.toml and lake-manifest.json. Do not run lake update during normal builds. Use the pinned binaries and project-local .venv. Keep generated builds, caches and virtual environments out of version control.

Write the exact intended statement first. Compare domains, binders, quantifier order, implicit instances, side conditions and conclusion with the source. Document equivalences and assumptions. Never resolve an error by changing the problem. Prefer constructive proofs where appropriate. Inspect elaborated types and terms with #check and #print. Run #print axioms for every instructional theorem, including solutions. Disclose propext, Classical.choice and Quot.sound individually and evaluate them against the intended foundations. They are not automatic errors or evidence of necessity. Reject sorryAx and unfinished proofs. Kernel acceptance and project axiom policy are separate checks.

## Structure and completion

Use docs/part-NN/chapter-NN/lesson-NN/ with index.md, exercises.md and solutions.md. Mirror this hierarchy under Lean4Academy/PartNN/ChapterNN/LessonNN/ with Examples.lean, Exercises.lean and Solutions.lean. Use two-digit numbers and matching namespaces. Keep solutions out of exercise imports. Include verified source in Markdown where practical. Keep infrastructure experiments in Lean4Academy/Verification/. Maintain explicit navigation in mkdocs.yml. No substantive Chapter 0–12 lessons during infrastructure setup.

Each lesson needs objectives, prerequisites, motivation, definitions, precise statements, derivations, worked mathematics and Lean examples, pitfalls, exercises, separate explained solutions, summary and references. Record mathematical correctness, elaboration/compilation, kernel acceptance, axiom dependencies and pedagogical completeness separately.

- Code Verified requires successful checks of every relevant module, specification correspondence and an acceptable axiom audit.
- Content Reviewed requires human review of mathematical accuracy and teaching quality, including exercises and solutions.
- Only both together count as complete. Invalidate affected judgments after edits. A build cannot award Content Reviewed.

## Mastery test templates

Every new or revised chapter test requires synchronized student templates before the chapter is complete. Follow MyWork/README.md. Use only the official test page and question-only Test.lean. Never import or copy solutions, hints or answer links. Preserve wording, numbering, assumptions and all subparts. Maintain a reviewed question inventory and exact bare Lean signatures in scripts/mastery/ChapterNN.json. Inspect every new format before extending the generator. Use pending files for unpublished tests. Never invent problems.

Run python3 -B scripts/mastery_templates.py and validate with python3 -B scripts/mastery_templates.py --check in a clean checkout. MkDocs also generates missing templates and upgrades untouched pending files. Inspect coverage, imports, namespaces and expected holes. Never overwrite, stage or publish personal responses. Only blank templates belong in Git. Keep MyWork outside the official Lean build. Unfinished student holes do not count as verified solutions.

## Verification and reporting

Run lake build and explicitly run lake build MODULE for each affected module, including isolated ones. Use lake env lean FILE for fresh diagnostics. Check the website with .venv/bin/python -m pip check and .venv/bin/mkdocs build --strict. Check links, navigation, snippets and rendering. Inspect git --no-optional-locks status --short before reporting.

Report completed work, exact created/modified/deleted paths, generated directories, commands and exit codes, builds and tests, kernel and axiom results, warnings, limitations, Git state and human review status. Mark skipped checks explicitly. See docs/development/ for architecture, workflow, verification policy and lesson template. Use the appropriate project Skill for authoring, formalization or auditing.
