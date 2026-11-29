---
label: PIP_SHIM
standing: user
why:
  - wrapper.md
  - ../goals.kb/home-member.md
authority:
  address: d1bf5615
  words: "IMO, have pip point at uv pip, comparable to python"
  about: what the bare `pip` should be
---

# `~/bin/shim/pip` (with `pip3` as a symlink) is `uv pip` aimed at `~/.venv`

It runs `VIRTUAL_ENV=~/.venv exec uv pip "$@"` from any directory, ahead of
any `.venv` the caller's project has, just as WRAPPER does for `python`. If
`~/.venv` is missing, it first runs `~/bin/python -c ''`, which creates the
environment and installs uv if needed. `--version` and `-V` print
`uv --version`, because `uv pip` has no version flag.

What `pip install` adds is undeclared. `python`'s own syncs keep it, since
`uv run` syncs inexactly, but a plain `uv sync` in `~` removes it. To keep
a package, declare it with `uv add --project ~ NAME`.
