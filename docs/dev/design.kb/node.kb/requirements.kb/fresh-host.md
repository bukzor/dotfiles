---
label: FRESH_HOST
standing: agent
why:
  - ../mission.md
  - ../goals.kb/pnpm-authority.md
---

# One setup step takes a bare host to working node, pnpm and corepack

Starting from a clone of the dotfiles and nothing else, one script ends
with the default node installed, `~/prefix/pnpm/bin/pnpm` running at the
version `~/package.json` pins, and corepack owned by `pnpm add -g`. Node 25
and later bundle no corepack, so the script cannot rely on one.
