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
stale-when: "`command -v python` is anything but `~/bin/python`, or `~/bin/python` stops running the home workspace's interpreter"
---

# python -- which interpreter answers, and with what packages

The **bare names** are `python` and `python3`: what a shell, a `#!/usr/bin/env
python3` shebang, or a `python -m` call reaches through PATH. Versioned names
(`python3.12`) and absolute paths (`/usr/bin/python3`) are outside this
record. The **home workspace** is the uv project at `~` (`~/pyproject.toml`,
`~/uv.lock`) and its environment, `~/.venv`.

This record commits the dotfiles to one answer for the bare names, on five
rungs: `mission`, `goals`, `requirements`, `architecture`, `components`.

Origin: session `d1bf5615` (2026-11-29), entry
`~/.claude/sessions.kb/buck-win10.kb/python-on-path.md`. The scripts and
logs there show the state this replaced.
