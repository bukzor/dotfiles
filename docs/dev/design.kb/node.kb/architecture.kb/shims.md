---
label: SHIMS
standing: agent
todo: true
why:
  - ../requirements.kb/every-shell.md
  - ../requirements.kb/cwd-independent.md
---

# mise's shims directory on PATH answers the bare names

Each shim is a symlink to the `mise` binary, which resolves the default node
and execs it: `node --version` through a shim took about 45 ms (measured
2026-11-29). A shim is a file
on PATH, so it serves any process that inherits PATH from `env.d`: cron,
anacron, scripts, editors, and interactive shells alike.

mise writes a shim for every executable of every installed version, so
version 20's `corepack` gets one even while the default is 26, which bundles
none. Shims are excluded for every name another owner holds (MISE_CONFIG).
