---
label: PNPM_AUTHORITY
standing: user
why:
  - ../mission.md
  - rational.md
authority:
  address: "docs/dev/adr/2026-02-13-000-global-npm-tooling-management.md; docs/dev/adr/2026-09-10-000-corepack-self-hosted-via-pnpm-add-g.md"
  words: "`pnpm add -g` is the sole authority for global npm-sourced tooling ... Corepack is now a `pnpm add -g`-managed package"
  about: who installs and upgrades global npm tools
---

# `pnpm add -g` is the sole authority over the global tools, corepack included

Global tools are installed and upgraded by `pnpm add -g` and nothing else:
not `npm install -g`, not a node version manager, not a package bundled
with a node. Two authorities generate different bin stubs, and an upgrade
under the wrong one leaves stubs pointing at removed versions
(`MODULE_NOT_FOUND`). pnpm itself is the exception the tool forces:
PIN_PICKS_PNPM.
