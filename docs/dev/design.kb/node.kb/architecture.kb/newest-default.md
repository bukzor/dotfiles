---
label: NEWEST_DEFAULT
standing: agent
todo: true
why:
  - ../goals.kb/latest.md
  - ../requirements.kb/upgrade-safe.md
---

# The global config asks for `node = "latest"`, and mise moves it forward daily

mise reads `latest` as the newest version **installed**. A shim installs the
newest available only when no version is installed (verified 2026-11-29:
with 20.19.0 installed, `node` ran 20.19.0 and `mise install` reported
"all tools are installed", while `mise outdated` showed 26.13.1).

`tool_update.global_auto = true` closes that gap: the first shim call after
`tool_update.check_duration` (24h by default) installs the newest release,
then runs it. The install's progress goes to stderr, and stdout stays the
program's (verified: `node -p 1` printed only `1` during an upgrade). Upgrades
replace a version, and `upgrade.auto_prune` removes the replaced one after a
day.

> [!DRAFT] 2026-11-29, agent-authored and vetoable: the alternative is a
> `mise upgrade node` step in the nightly `bin/pnpm-upgrade-g`, which would
> upgrade under that job's smoke test. Declined because it is code where
> one setting does the job, and because the nightly job already runs
> `pnpm` on whatever the default is, so a node release that breaks pnpm
> still fails there, loudly, within a day.
