---
label: PARENT_RULE
standing: agent
why:
  - ./a-parent-session-variable-of-our-own.md
  - ./a-bash-started-claude-inherits-its-parents-id.md
  - ./a-mod-reading-its-startup-environment.md
---

# How a session finds its parent session

A session's parent session is, in order:

- `BKZ_CLAUDE_PARENT_SESSION_ID`, if set;
- else the `CLAUDE_CODE_SESSION_ID` the process inherited at startup;
- else none, and the session is hand-started.
