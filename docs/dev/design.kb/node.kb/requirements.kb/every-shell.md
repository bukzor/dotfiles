---
label: EVERY_SHELL
standing: agent
why:
  - ../goals.kb/one-owner.md
---

# A plain non-interactive shell reaches the same node as an interactive one

cron's and anacron's `sh` load `.config/sh/env.d/` but no prompt hook, and
they run `pnpm-upgrade-g` daily. A node chosen by a prompt hook would
reach the interactive shell alone. This happened with direnv's `path_add`:
see the 2026-09-17 correction in
`docs/dev/adr/2026-09-10-000-corepack-self-hosted-via-pnpm-add-g.md`.
