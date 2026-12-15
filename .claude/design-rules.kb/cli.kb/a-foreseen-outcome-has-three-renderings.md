---
label: FORESEEN_OUTCOME
standing: agent
force: should
why:
- a-foreseen-failure-is-a-user-error.md
- a-stop-is-carried-in-the-output.md
- every-stop-is-also-recorded.md
---

# One foreseen outcome, three renderings

A UserError and a stop are one concept with three renderings: a message
on stderr, an exit status, and a stop record in the output. One
mechanism renders all three, so a pipeline stage that hits a UserError
passes it downstream as data.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
