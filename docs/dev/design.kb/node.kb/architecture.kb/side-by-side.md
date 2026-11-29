---
label: SIDE_BY_SIDE
standing: agent
todo: true
why:
  - ../goals.kb/any-version.md
  - ../requirements.kb/default-untouched.md
---

# `mise install node@X` fetches a version; `mise exec node@X -- CMD` runs it

`mise install` installs without activating, which is what `volta fetch` did.
`mise exec node@X -- CMD` runs CMD with that version first on PATH, and
installs it first if it is missing. Neither edits the global config, so the
bare names keep the default (verified 2026-11-29: 20.17.0, 20.18.0 and
20.19.0 installed beside 26.13.1, `node` still 26.13.1, and
`mise exec node@20.18.0 -- node --version` gave v20.18.0).

`mise use` writes a config file, so it is never the way to fetch. A
side-by-side version stays until it is uninstalled or `mise prune` removes
it, since no config asks for it.
