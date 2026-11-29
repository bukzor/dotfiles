---
label: PNPM_LOCATIONS
standing: user
why:
  - ../goals.kb/pnpm-authority.md
authority:
  address: "docs/dev/adr/2026-08-27-000-pnpm-11-global-tooling-mechanism.md"
  words: "Locations are declared in `~/.config/pnpm/config.yaml`, tracked in git"
  about: where pnpm's global bin and package directories live
---

# `~/.config/pnpm/config.yaml` puts the global tools under `~/prefix/pnpm`

`globalBinDir: ${HOME}/prefix/pnpm/bin` and
`globalDir: ${HOME}/prefix/pnpm/global`.

- Keys are camelCase. The kebab-case spellings and `prefix` are parsed and
  silently ignored.
- `${HOME}` is expanded; `~` and `$HOME` become literal paths.
- `storeDir` is unset, leaving the store at `~/.local/share/pnpm/store`.
- The file is configuration, not environment: `PNPM_HOME` was declined so
  that the setting stays reviewable as a diff.
