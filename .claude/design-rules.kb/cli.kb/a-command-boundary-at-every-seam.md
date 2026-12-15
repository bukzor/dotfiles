---
label: CUT_AT_SEAMS
standing: agent
force: should
why:
- ../../docs/dev/claims.kb/design/exposure.md
- programs-chain-their-own-commands.md
---

# A command boundary at every seam

Every seam gets a command: a process boundary, a file handoff, or a
point where the owner may rule. A seam found buried inside a function is
a missing command.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
