---
label: TRACE_EFFECTS
standing: agent
force: should
why:
- ../../docs/dev/claims.kb/design/owner-parity.md
---

# Every effect is traced; queries are traced only on request

Each effect is printed to stderr as a copy-pasteable line before it runs.
Queries show only at a higher verbosity, so the default log is the
replayable script of effects. Make the split the API: `run(...)` traces,
`query(...)` does not.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
