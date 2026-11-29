---
label: PROJECT_NODE
standing: agent
todo: true
why:
  - ../requirements.kb/cwd-independent.md
  - ../goals.kb/any-version.md
---

# A project's own node runs only through that project's package manager

A project that needs its own node declares it in `package.json` as
`devEngines.runtime` (`{"name": "node", "version": ..., "onFail":
"download"}`). pnpm fetches that node into the project's
`node_modules/.bin` and uses it for `pnpm run` and `pnpm exec`, much as
`uv run` uses a project's `.python-version`. The bare names keep the
default, in the project and out of it (verified 2026-11-29, pnpm 12.23.0 on
buck-win10: `pnpm run` gave v22.23.5, a musl build, while `node` gave
v26.13.1).

A project's `.nvmrc`, `.node-version` and `mise.toml` choose nothing
(GLOBAL_ONLY). Running such a project at its version is explicit:
`mise exec node@X -- CMD`.
