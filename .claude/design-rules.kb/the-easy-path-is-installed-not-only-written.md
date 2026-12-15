---
label: EASY_PATH
standing: agent
force: should
why:
- ../docs/dev/claims.kb/design/agents-consume.md
- limits-are-set-by-mechanism.md
---

# The easy path is installed, not only written

For agents, what makes a policy the easiest path is mostly outside the
library: a lint that bans the non-compliant call with a message naming
the compliant one, a must-read trigger at the occasion, and a project
template with all of it wired in.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
