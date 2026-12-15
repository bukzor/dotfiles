---
label: EXPOSURE_COSTS_LITTLE
standing: agent
force: should
why:
- ../../docs/dev/claims.kb/design/exposure.md
- ../../docs/dev/claims.kb/design/subtract.md
---

# Exposure is weighed apart from new features

A command over logic that already exists counts as exposure and costs
only its argument handling. A command that needs new logic is a feature,
weighed as any addition is. The two goals weigh different variables, so
they do not conflict.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
