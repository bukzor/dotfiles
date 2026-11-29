---
label: NO_RECURSION
standing: agent
why:
  - wrapper.md
---

# `--managed-python` keeps uv from finding the wrapper

Without it, uv can look for interpreters on PATH and execute the `python`
executables it finds there. One of them is `~/bin/python`, which calls uv
again, without end. Restricting uv to its own managed builds removes that
loop.
