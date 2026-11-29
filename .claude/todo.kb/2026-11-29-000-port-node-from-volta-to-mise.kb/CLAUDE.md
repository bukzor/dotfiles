# Sub-agent handoffs for porting node off volta, onto mise

Each file here is one sub-agent's unit of work toward the parent plan,
`../2026-11-29-000-port-node-from-volta-to-mise.md`. It carries both
directions of the handoff: the coordinator's brief, then the agent's own
record and report. Belongs here: work one agent can finish in one sitting
(≤60 min), scoped to named files. Does not belong: design (the node ledger,
`~/docs/dev/design.kb/node.md` and `node.kb/`), or work spanning waves.

A handoff file holds only what has no other home: what the unit was asked,
how far it got, what it chose and still doubts. Design, interfaces and
findings live in their own homes; a handoff file links to them, never
copies them.

## Protocol

1. The coordinator writes the file before launch: `required-reading:`,
   `blocked-by:`, and a **Problem Statement** (goal, scope as a file list,
   decisions already made). The launch prompt is only "do the task in PATH".
2. The agent works from the file and keeps it current: **Steps** as
   checkboxes, `[~]` on starting one and `[x]` on finishing it; **Decisions**
   with reasons; **Open Questions**. At the end, a **Final report**: check
   results, deviations from the brief, and where each result lives. It sets
   `status: done`, commits its unit, and replies with the path only.
3. While open, a later instruction is an in-place edit of the brief, and the
   message is "reread PATH". Once done, the file is a frozen record.

## Every agent, every task

- Read first: `~/.claude/reference.kb/bash-conventions.md`,
  `~/.claude/reference.kb/git/conventions.md`,
  `~/.claude/reference.kb/git/commit.md`, and for docs
  `~/.claude/must-read.kb/before/editing-documentation.md`. Then the brief's
  `required-reading:`.
- The repo is the dotfiles, rooted at `~` (`git-caution: personal`). Stay
  inside the brief's file list: a peer session works in `~` concurrently, and
  the index holds others' staged work (`Brewfile`). Never commit bare.
  Commit with `git -C ~ commit-files PATHS -- -m MSG`, ending the message
  with `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`, then
  `git -C ~ push`. For a file that also holds others' unstaged edits, stage
  only your hunks:
  `~/.claude/must-read.kb/before/git/staging-part-of-a-file--git-add-p.md`.
- Agent-authored normative text (claims, rules) is marked `[!DRAFT]` and
  dated where it enters; `[!@bukzor]` only records a ruling the user made.
- The host is buck-win10: Alpine (musl) on WSL2. Homebrew lives at
  `/home/linuxbrew/.linuxbrew` and runs glibc bottles on its own `ld.so`.
- Experiment with mise without touching the live host: point
  `MISE_DATA_DIR`, `MISE_CONFIG_DIR`, `MISE_CACHE_DIR`, `MISE_STATE_DIR` and
  `MISE_GLOBAL_CONFIG_FILE` into your own directory under
  `~/trash/2026-11-29-mise-trial/`. The trial left a musl mise v2026.11.15
  at `~/trash/2026-11-29-mise-trial/dl/mise`.
- Never `rm -rf`: move what you retire into `~/trash/`.
- Run everything in the foreground. If a sibling must land first, say so in
  your report and stop.
- The brief (frontmatter inputs, Problem Statement) is the coordinator's;
  edit only your own sections, in place, ≤60 lines.
