# Local setup

From the repository root, verify the pinned environment. Stop on a mismatch. Keep the provided manifest.

```sh
lean --version
lake --version
lake build
lake build Lean4Academy.Verification.Stage05
```

For an authorized fresh dependency setup, use `lake exe cache get` before building to populate Mathlib caches. This can write a user-level cache and needs separate authorization outside the workspace.

## Website

Create a new environment only if .venv is absent. Use the pinned requirements for repeat installations.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python -m pip check
.venv/bin/mkdocs build --strict
.venv/bin/mkdocs serve --dev-addr 127.0.0.1:8000
```

Open the local address shown by MkDocs. Check [rendering conventions](conventions.md) before editing.
