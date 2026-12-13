# Wrangling tmux windows and Claude sessions

Authority on surveying, triaging, moving and naming the user's tmux windows
and the Claude Code sessions in them.

## Standing

The sessions are the user's. You may look at them, move them and name them.
Stopping one is the user's act. Reach a session through `claude-rename` or
`SendMessage`, never by typing into its pane. Closing a session means moving its window to a `trash` tmux session; the
user stops it there. Its transcript stays resumable.

## Map: which pane holds which session

```sh
join -t$'\t' \
  <(tmux list-panes -a -F $'#{pane_id}\t#{session_name}:#{window_index}\t#{window_name}' | sort) \
  <(jq -r '[(.tmux // "-" | split(".")[-1]), .pid, .sessionId[:8], .status, (.name // "-"), .cwd] | @tsv' \
      ~/.claude/sessions/*.json | sort) \
  | sort -t$'\t' -k2,2V | column -t -s$'\t'
```

- `~/.claude/sessions/<pid>.json` is the live-session registry: `sessionId`,
  `cwd`, `name`, `status` (busy, idle, shell). Its `tmux` field is
  `SESSION:@WINDOW.%PANE` at launch; the session name goes stale when
  windows move, while `@window` and `%pane` ids don't change. Join on the pane
  id, and address windows by `@id` while moving them, since indexes shift.
- A pane missing from the join runs no Claude session: look at it with
  `tmux capture-pane -p -t TARGET`. A registry entry whose pid fails
  `kill -0` is stale.

## Purpose and state

- History: `Skill(claude-code-archeology)`. For each session, the user's first
  words and latest rulings say what it is for.
- Now: `tmux capture-pane -p -t @ID -S -25`. Read the recap line, any question
  waiting on the user, and the input box (an unsent draft follows `❯`).
- Which of the user's goals it serves:
  `~/.claude/reference.kb/reconciling-work-with-user-intent.md`.

## Triage and grouping

- To close: finished (nothing waits on the user), superseded, orphaned (its
  coordinator is gone or its purpose was ruled out), leftover shells. Before
  moving one, name what it would lose: an unsent draft, a pending question.
- `tmux new-session -d -s trash -P -F '#{window_id}'` (kill that first
  window after the moves), then `tmux move-window -s @ID -t trash:`.
- The rest: one tmux session per project or repo.
  `tmux move-window -r -t SESSION` renumbers; `base-index` may differ by
  session, so leave it.
- Moving a session's last window out destroys that session, and a client
  attached to it jumps elsewhere. Say so in the report.
- New windows: `tmux-spawn` (`~/.claude/must-read.kb/before/spawning-a-tmux-window.md`).

## Naming

- Name each window for what its session does now, in short kebab-case.
  Prefix panes not running Claude with their program: `sh:`, `vim:`.
- Windows: `tmux rename-window -t @ID -- NAME`. Here `allow-rename` is off,
  and naming a window turns off its automatic renaming;
  `~/bin/tmux-rename-window @ID ''` turns it back on.
- Claude sessions take their window's name.
  `claude-rename NAME SESSION-ID` queues the name, which takes effect at the
  session's next prompt. It refuses to replace a name the user typed: use
  `--force` only on the user's word.
- Verify against the registry's `name` field.

## Report

A table: `session:window`, name, purpose, state. Then what moved and what
waits on the user.
