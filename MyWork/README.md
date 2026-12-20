# Mastery test workspace

Each chapter has a written answer sheet and a Lean file. A pending notice means the chapter has no published test. Keep your answers private. The blank files here are tracked, so work in a personal copy or private checkout and never stage your answers.

For Chapter 00 run `lake build Lean4Academy.Chapter00.Test` from the repository root. Open both files in Chapter00. Replace each named Lean placeholder beginning with `?todo_` with your own work. Lean reports these as unfinished until you fill them in. Check progress with `lake env lean MyWork/Chapter00/MasteryTest.lean`. Keep the targets unchanged.

## Maintaining the blank copies

1. Publish the official question page at `docs/chapter-00/test.md` or `docs/part-NN/chapter-NN/test.md`. Use top-level numbered questions and headings like `## 6A · Title` for subparts. Keep solutions and hints separate.
2. Use [the Chapter 00 inventory](../scripts/mastery/Chapter00.json) as the format for `scripts/mastery/ChapterNN.json`. List every question and subpart in order. For formal tasks give the namespaces to open and bare declaration signatures keyed by question. Use empty lists for namespaces and an empty Lean mapping for written-only tests. This review step prevents the generator from guessing a theorem from prose.
3. For formal questions use the chapter's `Test.lean` module and include its snippet under `## Formal targets` as in Chapter 00. Check that the test and its imports contain no solutions. The generator reads only question sources and the inventory.
4. Run `python3 -B scripts/mastery_templates.py` from the project root. The strict MkDocs build also creates missing files and upgrades pristine pending notices. Existing filled or previously published sheets are preserved. Reconcile revised tests manually in a clean authoring checkout.
5. Run `python3 -B scripts/mastery_templates.py --check` on blank copies. Run `python3 -B scripts/test_mastery_templates.py` to test coverage, preservation and Lean diagnostics. Review each question and compile the official target module. Check that the only diagnostics in a fresh student file are its expected placeholder errors. Keep these files outside official builds and the published site.
