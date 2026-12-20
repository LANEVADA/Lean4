# Lean4 Academy

A theory-first Lean 4 textbook in development. Start with [Chapter 00](docs/chapter-00/index.md) and its [verification guide](Lean4Academy/Chapter00/README.md). See the [curriculum](CURRICULUM.md), [setup guide](docs/installation.md) and [contribution guide](CONTRIBUTING.md).

The project pins Lean 4.37.1 and Mathlib v4.37.1. Lake builds Lean4Academy. MkDocs Material renders docs/. Run commands from the repository root.

```sh
lake build
lake build Lean4Academy.Verification.Stage05
.venv/bin/mkdocs build --strict
```

The isolated verification module is outside the default import graph. See [verification policy](docs/development/verification-policy.md).
