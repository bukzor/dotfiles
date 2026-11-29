---
label: PYTHONPATH_SCOPE
standing: open
why:
  - lib-pythonpath.md
  - ../goals.kb/rational.md
---

# Should `bukzor.*` still reach Pythons outside the home workspace?

Exporting `PYTHONPATH` violates RATIONAL_PYTHON's "a dependency lives where it is
declared" for every Python it reaches beyond `~/.venv`. Removing it, by
deleting the line in `060-basics.sh`, scopes `bukzor.*` to the home
workspace. That would break anything outside dotfiles that imports
`bukzor.*` through it. No `~/bin` script does; repos under `~/repo` and
`~/claude` have not been checked. Settled by that check, and then by the
owner's ruling.
