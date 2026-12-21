---
label: LEG_VOCAB
standing: agent
why:
  - ../architecture.md
  - ../../../sh-config-loading.claims.md
  - ../requirements.kb/filetype-detection.md
  - registry-leg.md
---

# A leg is a file named for its context, from a closed list

`env.sh` (every invocation) · `login.sh` (login shells) · `rc.sh`
(interactive, any shell) · `bashrc` · `zshrc` · `inputrc` ·
`tmux.conf` · `init.lua` · `windows.reg` (the Windows registry,
REG_LEG) · `windows-task.xml` (a Task Scheduler task, `\intent.d\<intent>`,
in Task Scheduler's own XML, naming no user). A leg may require only legs whose context
contains its own (GUARD_MONO): `bashrc` may require `env.sh`; `env.sh`
may not require `bashrc`. `login.sh` replaces the earlier `profile`,
which nvim does not detect (FT_DETECT).

> [!DRAFT] agent-authored 2026-12-21, vetoable: `windows-task.xml`, on the
> precedent of REG_LEG and `winget.json`, a leg in its consumer's own import
> format. First leg: `wsl-boot-at-logon/`.
