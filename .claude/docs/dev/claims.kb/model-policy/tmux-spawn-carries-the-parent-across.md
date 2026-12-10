---
label: TMUX_THREAD
standing: agent
todo: true
why:
  - ./claude-marks-what-its-tools-start.md
  - ./a-parent-session-variable-of-our-own.md
---

# `tmux-spawn` carries the parent across

When `tmux-spawn` runs inside a session (`CLAUDE_CODE_SESSION_ID` set), it
opens the window with `-e CLAUDE_CODE_CHILD_SESSION=1` and
`-e BKZ_CLAUDE_PARENT_SESSION_ID=$CLAUDE_CODE_SESSION_ID`. Run by hand, it
adds neither, so the owner's windows stay hand-started.
