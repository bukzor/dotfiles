---
label: LIB_FOR_MECHANISM
standing: agent
force: should
why:
- ../docs/dev/claims.kb/design/subtract.md
- cli.kb/emitting-json-lines-is-plain-code.md
- a-concern-lives-at-the-highest-level-that-can-address-it.md
---

# A policy gets a library only where it needs a mechanism

Where plain code complies with a policy, the policy is written down and
no library is made. A library is for a mechanism that repeats across
programs and is not plain code.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
