---
label: DATED_PIN
standing: agent
why:
  - ../goals.kb/latest.md
  - ../goals.kb/rational.md
---

# A problematic release is avoided by a dated pin in the global config

> [!DRAFT] 2026-11-29, agent-authored and vetoable. The policy is the
> user's (NODE_LATEST); this mechanism is not.

When the newest node breaks a consumer NODE_LATEST names, `node = "latest"`
becomes a version prefix that excludes it (`node = "24"`), with a comment
on the same line giving the date, the problem (an upstream issue link where
one exists), and the condition for removing it. The pin returns to
`"latest"` once that condition holds. No pin is set today.
