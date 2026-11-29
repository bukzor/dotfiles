---
label: NO_SELF_HEAL
standing: user
why:
  - ../goals.kb/pnpm-authority.md
authority:
  address: "docs/dev/adr/2026-09-10-000-corepack-self-hosted-via-pnpm-add-g.md"
  words: "No self-healing was added to `pnpm-upgrade-g` for a poisoned cache entry"
  about: whether the upgrade job works around upstream breakage
---

# The upgrade job fails loudly rather than working around upstream breakage

A script that silently works around its upstream's breakage hides the next
incident. Investment goes into failure alerting instead
(`docs/dev/adr/2026-08-27-001-scheduled-job-health.md`).

The recovery when a corepack or pnpm release breaks the chain: pin pnpm back
to a known-good version with the existing corepack
(`corepack use pnpm@<good>`), use that pnpm to install a current corepack
(`pnpm add -g corepack@latest`), move the poisoned
`~/.cache/node/corepack/v1/pnpm/<version>/` into `~/trash/`, then retry
`corepack use pnpm@latest`.
