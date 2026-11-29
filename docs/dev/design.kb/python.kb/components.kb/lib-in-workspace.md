---
label: LIB_IN_WORKSPACE
standing: user
why:
  - ../goals.kb/home-member.md
  - ../goals.kb/rational.md
authority:
  address: d1bf5615
  words: "it's *intended* to be a namespace package, with some sub-modules packaged as-needed/as-wanted ... sounds right."
  about: putting ~/lib/pythonpath on ~/.venv's import path through the home project
verify: "cd / && env -u PYTHONPATH python -c 'import bukzor.ansi'"
---

# The home project's editable install puts `~/lib/pythonpath` on `~/.venv`'s `sys.path`

`~/pyproject.toml` builds with hatchling, ships no modules of its own
(`bypass-selection = true`), and names `lib/pythonpath` in `dev-mode-dirs`.
Its editable install, which `uv sync` and the wrapper's `uv run` perform,
writes `_bukzor_home.pth` containing that directory. As a result every
caller of `~/.venv`'s interpreter can import `bukzor.*`, including the bare
names, `~/.venv/bin` console scripts, nvim's provider, cron, and runit,
without needing a shell.

`bukzor` is a namespace package by intent: no `__init__.py`. A submodule
packaged on its own later, as a workspace member or any distribution that
ships `bukzor/<sub>`, adds another portion, and the portions merge across
`sys.path` entries.
