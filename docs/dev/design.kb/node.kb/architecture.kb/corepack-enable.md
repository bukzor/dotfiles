---
label: COREPACK_ENABLE
standing: agent
verdict: superseded
why:
  - ../requirements.kb/upgrade-safe.md
---

# ~~`corepack enable pnpm` writes the `pnpm` entry point~~

`corepack enable pnpm --install-directory ~/prefix/pnpm/bin`
(`docs/dev/adr/2026-08-27-000-pnpm-11-global-tooling-mechanism.md`) writes
symlinks into the corepack of one versioned node image, so every node
upgrade broke `pnpm` until it was re-run. The corepack package's own bins
(COREPACK_SELF_HOSTED) call `node` by name, and replace it.
