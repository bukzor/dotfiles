---
label: SHIM_PATH
standing: agent
todo: true
why:
  - ../architecture.kb/shims.md
  - ../architecture.kb/other-nodes.md
  - ../architecture.kb/corepack-self-hosted.md
---

# `900-path.sh` puts `$HOME/.local/share/mise/shims` where `$VOLTA_HOME/bin` was

That slot in `.config/sh/env.d/900-path.sh` sits behind `$PREFIX/pnpm/bin`,
so the global tools' `pnpm` and `corepack` win, and ahead of Homebrew's
`bin`, `/usr/local/bin` and `/usr/bin`, so no other node does. The directory
is mise's default data directory (`MISE_DATA_DIR` unset) on every host.

Before the first `mise install`, the directory is empty and a bare `node`
finds whatever comes later on PATH. SETUP_NODE installs first.
