---
label: ROOT_HOME
standing: open
why:
  - ../components.md
  - tree-home.md
  - ../architecture.kb/root-intent.md
---

# Where does the root intent live, now that the tree is `~/.config/intent.d/`?

ROOT_INTENT has `~/.config/sh/` as the root and `intent.d/` as its
children; TREE_HOME moves the children out from under it. Candidates:
the root stays at `~/.config/sh/` (`functions.sh` + `functions.d/`),
sourced by the entry points and parent to nothing on disk, so the
parent/child relation becomes "sourced first" rather than nesting; or
the root moves into the tree as `~/.config/intent.d/functions.d/`.
Recommendation: stay -- non-shell legs (`windows.reg`) don't require the
shell function library, so it isn't the whole tree's root anymore.
