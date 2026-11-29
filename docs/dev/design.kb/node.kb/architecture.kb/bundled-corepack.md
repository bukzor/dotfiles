---
label: BUNDLED_COREPACK
standing: user
verdict: superseded
why:
  - ../goals.kb/pnpm-authority.md
authority:
  address: "docs/dev/adr/2026-09-10-000-corepack-self-hosted-via-pnpm-add-g.md"
  words: "Bundled-node was a dead end."
---

# ~~corepack comes bundled with node~~

pnpm 12 needs corepack 0.35.0 or later. Node 22 and 24 bundle 0.34.x, and
node 25 onward bundles no corepack at all, so no node release can supply
it. Superseded by COREPACK_SELF_HOSTED.
