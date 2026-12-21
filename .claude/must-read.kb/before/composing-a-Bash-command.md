---
triggers:
  - read: ~/.claude/reference.kb/bash-conventions.md
---

# Before composing a Bash command

The Bash() tool runs every command under `set -euo pipefail`, `shopt -s
failglob`, and `set -x` — so each is traced as `+ $ <cmd>`.
The trace is your label: never `echo` a filename before reading it. Dump files
with headers in one command — `tail -n +1 -- f1 f2`.

## Bash() tool quirks

- Enclose any `cd` in a subshell — `(cd a/b && ls)` — cwd changes *sometimes*
  persist to later invocations.
- Prefer GNU `parallel` over `run_in_background`: blocks once, labeled output,
  fail-fast — `parallel --tag --halt now,fail=1 ::: 'cmd1' 'cmd2'`. Reserve
  `run_in_background` for truly async work checked much later.
- Stdin is the rest of your script: the command arrives as a heredoc. Any
  command that reads stdin (`claude -p`, `ssh`, `python -`) eats the lines
  after it and may run them. Give it `</dev/null`.

  > [!DRAFT] agent-authored 2026-12-21, vetoable -- a `claude -p` test read
  > the rest of its Bash() script as its prompt and executed it.
