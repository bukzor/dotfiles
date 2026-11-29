---
label: UPGRADE_SAFE
standing: agent
why:
  - ../goals.kb/latest.md
  - ../goals.kb/rational.md
---

# A change of default node strands nothing built on it

After the default moves, `pnpm`, `corepack` and every global tool still run,
now on the new default, with no re-run setup step. Under the old mechanism a
node upgrade broke `pnpm` until `corepack enable` was re-run (COREPACK_ENABLE).
