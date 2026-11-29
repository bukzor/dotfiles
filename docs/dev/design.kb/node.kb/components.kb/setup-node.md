---
label: SETUP_NODE
standing: agent
todo: true
why:
  - ../requirements.kb/fresh-host.md
  - ../architecture.kb/corepack-self-hosted.md
  - ../architecture.kb/pin-picks-pnpm.md
---

# `setup/node.sh` installs mise, the default node, and the pnpm chain

Run with `env.d`'s PATH and variables in place:

    brew install mise
    mise install
    cd ~ && npx --yes corepack@latest pnpm add -g corepack
    pnpm-upgrade-g

- `mise install` installs the newest node and writes its shims.
- `npx` comes with that node. The one-shot corepack it runs reads
  `~/package.json`'s pin and runs that pnpm, which installs the permanent
  corepack, and with it the `pnpm` stub, into `~/prefix/pnpm/bin`. pnpm
  refuses a global install whose bin directory is not on PATH, so PATH must
  already hold `~/prefix/pnpm/bin`.
- `pnpm-upgrade-g` installs the rest of the declared set, moves the pin,
  and ends in its smoke test.

The first three lines were verified 2026-11-29 under a scratch `HOME` on
buck-win10, with node 26.13.1 and no corepack anywhere on PATH: the result
was `~/prefix/pnpm/bin/{corepack,pnpm,pnpx,yarn,yarnpkg}`, and `pnpm
--version` printed the pinned 12.23.0 in `~` and in `/tmp`. `brew install
mise` and `pnpm-upgrade-g` were not run there.

`setup/npm.sh` and `setup/pnpm.sh` are symlinks to it.
