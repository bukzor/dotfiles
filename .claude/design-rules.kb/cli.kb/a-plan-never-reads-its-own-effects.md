---
label: PLAN_READS
standing: agent
force: should
why:
- ../preview-by-default.md
- ../name-things-before-starting-them.md
---

# Planning reads the world, never the plan's own effects

While planning, a command may query the world, but not the results of
its own planned effects. One that needs to is ill-factored: it should
mint the names up front rather than read them back.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
