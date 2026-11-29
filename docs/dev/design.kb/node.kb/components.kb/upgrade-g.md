---
label: UPGRADE_G
standing: user
why:
  - ../goals.kb/pnpm-authority.md
  - ../architecture.kb/pin-picks-pnpm.md
  - ../architecture.kb/no-self-heal.md
authority:
  address: "docs/dev/adr/2026-08-27-000-pnpm-11-global-tooling-mechanism.md"
  words: "Every upgrade run ends in a smoke test."
  about: how the global tools are upgraded
---

# `bin/pnpm-upgrade-g` upgrades the declared set, then pnpm, then checks

anacron runs it daily, from `~` (after `. ~/.profile`):

1. One `pnpm add -g` of every name in `~/.config/pnpm/global/package.json`
   at `@latest`, carrying the fixed `--allow-build=` list. pnpm keys the
   global install directory on the effective settings, so a run with a
   different flag list can land in an empty directory and unlink every bin
   it did not install. Install scripts can be approved only on the command
   line: the global config rejects `allowBuilds`, and `pnpm approve-builds`
   refuses global packages.
2. `corepack use pnpm@latest`, which moves the pin (PIN_PICKS_PNPM).
   corepack is in the declared set, so step 1 has already upgraded the
   corepack this step runs.
3. A smoke test: the global bin directory is on PATH, every declared
   package is installed, and the pin matches `pnpm -v`.

`~/.config/pnpm/global/package.json` is the only restorable record of the
declared set: pnpm 11 and later keep no aggregate manifest. Only its names
are read. Path-installed packages do not belong in it.
