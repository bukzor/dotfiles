---
label: ONE_RULE_ONE_SOURCE
standing: agent
force: should
why:
- ../docs/dev/claims.kb/design/subtract.md
---

# A rule has one implementation

A rule that is both stated and enforced, or computed by more than one
consumer, has one implementation every consumer reads. Factor it out when
a second consumer appears, before the second copy is written. Diagnostic:
one constant (`EHELD = 3`) defined in a bash script and a Python module.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
