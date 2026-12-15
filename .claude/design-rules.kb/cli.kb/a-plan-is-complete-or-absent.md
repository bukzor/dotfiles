---
label: PLAN_COMPLETE
standing: agent
force: should
why:
- ../preview-by-default.md
---

# A plan is complete before any of it is performed

The whole plan exists before any effect is performed. If any input fails
its check, no plan is printed and the command exits nonzero, so no
partial plan can run. Report every failed input, not the first.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
