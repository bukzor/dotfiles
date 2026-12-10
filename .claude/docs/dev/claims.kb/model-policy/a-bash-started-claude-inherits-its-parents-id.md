---
label: INHERITED_ID
standing: open
holder: agent
why:
  - ./claude-marks-what-its-tools-start.md
---

# A Bash-started `claude` inherits its parent's session id

A `claude` started from a Bash call carries the calling session's
`CLAUDE_CODE_SESSION_ID` in its startup environment, before it sets its own
for its children. Ordinary inheritance predicts it; reading a child's
`/proc/PID/environ` closes it.
