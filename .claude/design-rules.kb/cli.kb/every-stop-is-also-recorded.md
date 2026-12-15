---
label: STOPS_KEPT
standing: agent
force: should
why:
- ../../docs/dev/claims.kb/design/agents-consume.md
- a-stop-is-carried-in-the-output.md
---

# Every stop is also written where the record keeps it

A consumer that loses stdout, by cutting it short or by exiting on the
stop's own status, then loses nothing. Agent consumers do both. One
mechanism: a tee filter that streams each value on and appends it to the
record.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
