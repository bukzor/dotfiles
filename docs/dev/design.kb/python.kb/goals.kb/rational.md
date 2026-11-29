---
label: RATIONAL_PYTHON
standing: user
why:
  - ../../rational.md
authority:
  address: d1bf5615
  words: "i think a RATIONAL at python scope, saying what 'rational' means in relation t python makse sense, in addition"
  about: RATIONAL applied to Python
---

# For Python, rational means:

- **One owner per name.** `~/bin/python` owns `python`/`python3`, and
  `~/bin/shim/pip` owns `pip`/`pip3`. No other interpreter answers a bare
  name, whatever PATH holds.
- **Only intended inputs.** The interpreter and its packages come from `~`'s
  configuration alone: never the caller's project pin, never which Homebrew
  formula pulled in a Python.
- **The configuration states the choice.** The version is whatever uv reads
  from `~`: no pin means the latest, `requires-python` is the floor, and a
  global pin overrides within it. No wrapper code chooses a version.
- **Nothing snapshots a choice that can change.** Each call resolves the
  interpreter and syncs `~/.venv` afresh; no install-time link stands in for
  the configuration.
- **A dependency lives where it is declared.** What the dotfiles' Python code
  needs is in `~/pyproject.toml`, and `~/lib/pythonpath` comes in through
  the home project, not through a shell variable.
