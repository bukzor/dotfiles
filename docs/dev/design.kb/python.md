---
label: PYTHON
standing: agent
ontology:
  - bare names
  - home workspace
non-claim-tokens:
  - PATH
  - PWD
  - PYTHONPATH
  - PYTHONSTARTUP
stale-when: "the dotfiles install, run, or rely on a Python interpreter, package, or tool that no claim here accounts for -- or `~/bin/python` stops running the home workspace's interpreter"
---

# python -- how the dotfiles manage Python

**Design principle: rational.** Every Python behavior on every host follows
from a decision recorded here, and from nothing else: one owner per command
name, resolution from intended inputs only, the choice stated in
configuration, nothing frozen that can change, and every dependency declared
where it's used. RATIONAL (`python.kb/goals.kb/rational.md`) states the
standard. Every other claim answers to it.

In scope:

- the interpreters on a host, and which one each caller reaches
- the dotfiles' own Python code: `~/bin`'s scripts and `~/lib/pythonpath`
- where that code's dependencies are declared and installed
- the Python CLI tools the dotfiles install
- editor integrations that run Python

A project under `~` that has its own `pyproject.toml` manages its own
Python. This record only promises that the project's choices never reach
the bare names.

The **bare names** are `python` and `python3`: what a shell, a `#!/usr/bin/env
python3` shebang, or a `python -m` call reaches through PATH. The **home
workspace** is the uv project at `~` (`~/pyproject.toml`, `~/uv.lock`) and
its environment, `~/.venv`.

The record has five rungs: `mission`, `goals`, `requirements`,
`architecture`, `components`.

Origin: session `d1bf5615` (2026-11-29), entry
`~/.claude/sessions.kb/buck-win10.kb/python-on-path.md`. The scripts and
logs there show the state this replaced.
