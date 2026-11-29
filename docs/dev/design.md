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

**Design principle: rational.** Every behavior the dotfiles produce, on any
host, follows from a decision recorded here, and from nothing else:

- one owner per name;
- resolution from intended inputs only;
- the choice stated in configuration, never worked around;
- nothing frozen that can change;
- every dependency declared where it's used.

The standard is RATIONAL (`design.kb/rational.md`). Each subsystem's record
spells out what it means there (`RATIONAL_<SUBSYSTEM>`), and a claim that
breaks it is a design defect.

One theory per designed subsystem, each a claim ledger
(`Skill(llm-claims-kb)`, stratified per `Skill(llm-design-kb)`):
`design.kb/<subsystem>.md` beside `design.kb/<subsystem>.kb/`. The
formal bases they rest on live beside this file as flat ledgers
(`*.claims.md`); a design record cites those, and restates nothing.

Subsystems:

- `intent-d` -- how `~/.config/sh` is organized and loaded.
- `python` -- how the dotfiles manage Python: interpreters, the bare names,
  the home workspace, and the tools the dotfiles install.

## Scans

```bash
grep -rH '^standing:' docs/dev/design.kb/                # who signed what
grep -rHE '^standing: (open|agent)' docs/dev/design.kb/  # awaiting the owner
grep -rl '^todo: true' docs/dev/design.kb/               # decided, not yet built
```
