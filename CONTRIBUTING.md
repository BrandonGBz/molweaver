# Contributing

Thank you for helping improve MolWeaver. This project is intended for reproducible scientific visualization and AI-agent workflows.

## Branches

- Do not work directly on `main`.
- Use short branches such as `docs/update-agent-guide`, `fix/output-name-validation`, or `feat/new-preset`.

## Commits

Use Conventional Commits:

- `feat: add surface preset`
- `fix: reject unsafe output names`
- `docs: improve Windows installation guide`
- `test: cover render request validation`

## Local checks

```powershell
python -m ruff check .
python -m pytest
```

Install the development and MCP extras with `python -m pip install ".[dev,mcp]"`
before running the full unit suite.

With PyMOL available, run `python -m pytest -s tests/pymol_smoke.py` separately.
This downloads the public RCSB structure 1GYC and checks inspection, alignment,
PNG rendering and artifact downloads. GitHub Actions runs this check in its
dedicated PyMOL Smoke workflow.

## Presets

New presets should include:

- a clear scientific use case,
- safe PyMOL selections,
- a JSON example using public PDB `1GYC` or another public structure,
- documentation in `docs/presets.md`.

## Bug reports

Please include:

- OS and Python version,
- PyMOL installation method,
- endpoint and request JSON,
- sanitized error output.

Do not include private file paths, unpublished structures, credentials, or generated research images.

## Documentation

Docs contributions are welcome. Keep examples public, reproducible, and free of personal paths.

## What will not be accepted

- Private or unpublished structures without an explicit public license.
- Secrets, credentials, tokens, or real `.env` files.
- Heavy generated outputs, conda environments, micromamba binaries, or rendered image folders.
- Arbitrary PyMOL command execution enabled by default.
