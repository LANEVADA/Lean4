# Architecture

Lake manages the Lean library and pinned Mathlib sources. MkDocs renders Markdown from docs into site. Keep generated .lake, .venv and site directories local. The root AGENTS.md governs authority and review.

[Chapter 00](../chapter-00/index.md) precedes the four parts. Its standalone directories are `docs/chapter-00/` and `Lean4Academy/Chapter00/`. Chapters 01–12 follow the layout below.

| Purpose | Markdown under docs | Lean under Lean4Academy |
| --- | --- | --- |
| Lesson | part-NN/chapter-NN/lesson-NN/index.md | PartNN/ChapterNN/LessonNN/Examples.lean |
| Problems | exercises.md | Exercises.lean |
| Answers | solutions.md | Solutions.lean |

Use two digits for each number. Increment chapter numbers across parts. Keep examples independent of exercises and solutions. Solutions may import exercises. Use snippets from compiled files to avoid duplicate code. List pages explicitly in mkdocs.yml. Keep experiments under Verification and target them independently.

See the [workflow](workflow.md) and [lesson template](lesson-template.md).
