---
label: LIB_PYTHONPATH
standing: agent
why:
  - lib-in-workspace.md
---

# The shell also exports `PYTHONPATH=~/lib/pythonpath` and `PYTHONSTARTUP=~/.pythonrc.py`

Both come from `.config/sh/env.d/060-basics.sh`. For the home interpreter,
`PYTHONPATH` duplicates LIB_IN_WORKSPACE. What it adds is `bukzor.*` in every
other Python launched from a shell: other projects' venvs and the distro's
`/usr/bin/python3`.

`.pythonrc.py` imports `bukzor.readline` inside `try`/`except ImportError`,
so an interactive Python that can't import it starts cleanly without the
hook.
