# Linux and macOS Installation

Linux x86_64, macOS Intel, and macOS Apple Silicon are supported experimentally through conda-forge or micromamba.

## Quick install

```bash
git clone https://github.com/BrandonGBz/molweaver.git
cd molweaver
chmod +x install.sh start_server.sh
./install.sh
./start_server.sh
```

One-command install:

```bash
./install.sh --start
```

## What the installer does

- Creates or reuses `.venv` when the system Python supports it
- Installs the API in the PyMOL environment when the local Python cannot create a virtual environment
- Installs `requirements.txt`
- Creates or reuses `tools/pymol_env`
- Creates `.env` from `.env.example` when needed
- Prefers system `micromamba`, `mamba`, or `conda` when available
- Falls back to a local `micromamba` download when no package manager is installed
- Verifies `pymol2` inside the local PyMOL environment

## WSL2

Clone with Git inside WSL and use a directory in your Linux home, such as
`~/projects/molweaver`. Run the Linux installer from that clone. Create a
separate clone and environments for native Windows.

## Notes

- Headless Linux systems may need Xvfb or OpenGL support for full rendering.
- macOS requires a conda-forge build of `pymol-open-source`.
- Keep the shell and conda environment on the same CPU architecture on macOS.
- The API still runs locally on `127.0.0.1` by default.
