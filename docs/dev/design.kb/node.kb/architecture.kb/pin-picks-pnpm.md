---
label: PIN_PICKS_PNPM
standing: user
why:
  - ../goals.kb/pnpm-authority.md
authority:
  address: "docs/dev/adr/2026-08-27-000-pnpm-11-global-tooling-mechanism.md"
  words: "the pin in `~/package.json` is not a bookkeeping detail beside the mechanism, it *is* the mechanism"
  about: how pnpm's own version is chosen and moved
---

# `~/package.json`'s `packageManager` pin chooses pnpm's version

corepack's `pnpm` runs the version that pin names, verifying its
`+sha512...` integrity hash, and `corepack use pnpm@latest`, run in `~`,
moves it. pnpm can be neither a global package (`ERR_PNPM_GLOBAL_PNPM_INSTALL`)
nor self-updating under corepack (`ERR_PNPM_CANT_SELF_UPDATE_IN_COREPACK`).
Anything comparing the pin to `pnpm -v` strips the hash first.
