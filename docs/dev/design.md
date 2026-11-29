---
label: DESIGN
standing: agent
ontology:
  - design record
non-claim-tokens:
  - DAG
stale-when: a sub-ledger here that no longer describes what the dotfiles do, and carries no `todo:` saying so
---

# ~ (dotfiles) -- design records, as ledgers

**Design principle: rational** (`design.kb/rational.md`). Each name
behaves as a simple "as if" account says it does, however it's used.

One theory per designed subsystem, each a claim ledger
(`Skill(llm-claims-kb)`, stratified per `Skill(llm-design-kb)`):
`design.kb/<subsystem>.md` beside `design.kb/<subsystem>.kb/`. The
formal bases they rest on live beside this file as flat ledgers
(`*.claims.md`); a design record cites those, and restates nothing.

Subsystems:

- `intent-d` -- the environment's configuration as a tree of intents,
  `~/.config/intent.d/`, applied by `~/bin/intent.d-apply`. Today the tree
  holds Windows registry legs only.

  > [!TODO] Shell, tmux, and nvim legs, and the loader that sources them.
  > Until it lands, `~/.config/sh/` holds the shell configuration, loaded
  > as before (`~/.claude/todo.kb/2026-09-22-000-migrate-config-sh-to-intent-d.md`).

  > [!TODO] The record's own mission, title, and stale-when still name the
  > shell and `~/.config/sh`. Their wording waits on the owner's ruling
  > (`design.kb/intent-d.kb/mission-scope.md`).
- `python` -- how the dotfiles manage Python: interpreters, the bare names,
  the home workspace, and the tools the dotfiles install.
- `node` -- how the dotfiles manage node: the default node and the bare
  names, versions fetched beside it, and pnpm, corepack and the global npm
  tools on top.

## Scans

```bash
grep -rH '^standing:' docs/dev/design.kb/                # who signed what
grep -rHE '^standing: (open|agent)' docs/dev/design.kb/  # awaiting the owner
grep -rl '^todo: true' docs/dev/design.kb/               # decided, not yet built
```
