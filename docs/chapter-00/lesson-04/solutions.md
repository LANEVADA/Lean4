# Solutions · 0.4

**1.** Lake records resolved revisions in `lake-manifest.json`. Elan reads `lean-toolchain` for the project selection.

**2.** Check the working directory contains the Lake configuration. Check that the Mathlib checkout exists at the expected revision and run the file through Lake's environment. A missing compiled module can still require a build.

**3.** Given $n$, the declaration `localZero n` already has exactly the target type. Applying it reuses its proof. The earlier reflexivity proof supplied the independent derivation.

## Checked solution

```lean4
--8<-- "Chapter00/Lesson04/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-05/index.md)
