---
label: LIB_PYTHONPATH
standing: agent
why:
  - ../goals.kb/home-member.md
---

# `bukzor.*` comes from `~/lib/pythonpath`, through `PYTHONPATH`

`.config/sh/env.d/060-basics.sh` exports
`PYTHONPATH=~/lib/pythonpath` and `PYTHONSTARTUP=~/.pythonrc.py`. Because
these are shell settings, they reach only processes launched from a shell.
