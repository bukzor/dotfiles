# intent.d -- the interactive environment, organized by intent

> [!DRAFT] agent-authored 2026-11-29, vetoable.

Each directory is an intent (one behavior); each file in it is a leg, named
for the context that consumes it, from a closed list. Design:
`~/docs/dev/design.kb/intent-d.md` (the list: `intent-d.kb/architecture.kb/leg-vocabulary.md`).

`~/bin/intent.d-apply` applies the tree. Live legs, and what applies them:

- `windows-task.xml` -- each goes to `~/lib/wsl-only/windows-task-apply.ps1`,
  unelevated (no prompt), and becomes the task `\intent.d\<intent>`. A leg
  names no user; the applier fills in whoever applies it.
- `windows.reg` -- every one goes to `~/bin/wsl-only/windows-reg-apply
  FILE...` in one call (elevated: one UAC prompt).
  A leg deletes the subtrees it owns before recreating them; in a key it
  shares (`windows-keybinds/`), it sets only its own values. Check
  file-association changes with `~/lib/wsl-only/open-with-handlers.ps1`.

> [!TODO] Shell, tmux, and nvim legs (`env.sh`, `bashrc`, `zshrc`, ...) are
> not loaded yet: nothing reads them until the loader lands
> (`~/.claude/todo.kb/2026-09-22-000-migrate-config-sh-to-intent-d.md`, M1).
> Until then, shell config stays in `~/.config/sh/`.
