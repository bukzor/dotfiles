---
label: COREPACK_WRAPPER
standing: agent
verdict: retired
why:
  - corepack-self-hosted.md
---

# ~~`~/bin/corepack` reaches corepack through `volta which node`~~

The wrapper ran the corepack bundled with volta's default node. It shadowed
the self-hosted corepack in shells without direnv, ran a corepack too old
for pnpm 12, and was removed in commit `6fb95d2` (2026-09-22). Nothing needs a
version-manager query for the default node now: DEFAULT_NODE.
