---
label: COREPACK_SELF_HOSTED
standing: user
why:
  - ../goals.kb/pnpm-authority.md
  - ../requirements.kb/upgrade-safe.md
authority:
  address: "docs/dev/adr/2026-09-10-000-corepack-self-hosted-via-pnpm-add-g.md"
  words: "Corepack is now a `pnpm add -g`-managed package"
  about: where corepack, and so pnpm, come from
---

# corepack is a `pnpm add -g` package, and its bins are the entry points

The `corepack` package declares the bins `corepack`, `pnpm`, `pnpx`, `yarn`
and `yarnpkg`, so one `pnpm add -g corepack` puts all five in
`~/prefix/pnpm/bin`, with no `corepack enable`. Each is a pnpm bin stub
that execs `node` by name, so it runs on the default node, whatever that is
at the time of the call. corepack's version tracks npm's registry, not
node's bundling.
