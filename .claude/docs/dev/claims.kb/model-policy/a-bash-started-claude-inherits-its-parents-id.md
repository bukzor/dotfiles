---
label: INHERITED_ID
standing: bare
verify: model-policy.d/probe-pathways.sh
why:
  - ./claude-marks-what-its-tools-start.md
---

# A Bash-started `claude` inherits its parent's session id

A `claude` started from a Bash call keeps the calling session's
`CLAUDE_CODE_SESSION_ID` (and `CLAUDE_CODE_CHILD_SESSION=1`) in its own process
environment. Claude Code puts its own id only into the environment of what it
starts, so the inherited value stays readable for the whole session.
