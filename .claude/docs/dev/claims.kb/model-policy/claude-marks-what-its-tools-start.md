---
label: CHILD_MARK
standing: bare
verify: curl -sSL https://code.claude.com/docs/en/env-vars.md | grep -n 'CLAUDE_CODE_CHILD_SESSION'
---

# Claude Code marks what its tools start, and tmux drops the mark

Claude Code sets `CLAUDE_CODE_CHILD_SESSION=1` (and `CLAUDECODE=1`) in
processes its Bash, PowerShell and Monitor tools and its hooks start, and
`CLAUDE_CODE_SESSION_ID` in a Bash call's environment. The marks are inherited
environment, so whatever resets it drops them: a new tmux window takes the
tmux server's environment, likewise `env -i`, ssh, systemd-run, cron. This
session, opened in a tmux window, started with `TMUX_PANE` and no Claude
variable.
