# Known Issues

- PyMOL pip installation may fail on Windows because of native DLL issues.
- Conda or micromamba installation is recommended.
- Headless Linux or macOS runners may need Xvfb or OpenGL support for full ray-traced rendering.
- Linux support needs more testing.
- Local file paths are OS-specific.
- The PyMOL Smoke workflow uses conda-forge and the public RCSB structure 1GYC.
  A network failure reaching RCSB will fail the smoke test.
