---
label: NODE_RATIONAL
standing: agent
why:
  - ../../rational.md
---

# For node, rational means:

> [!DRAFT] 2026-11-29, agent-authored and vetoable, on the pattern of
> python's RATIONAL (`../../python.kb/goals.kb/rational.md`).

- **One owner per name.** mise's shims own `node`, `npm` and `npx`;
  `pnpm add -g` owns everything in `~/prefix/pnpm/bin`, `pnpm` and
  `corepack` included. No other node answers a bare name, whatever PATH
  holds.
- **Only intended inputs.** The default node comes from mise's global
  config alone: never a caller's project file, never which package pulled
  in a node.
- **The configuration states the choice.** The version is what that config
  asks for. A deviation from the newest is a pin written there, with its
  reason.
- **Nothing snapshots a choice that can change.** What sits on top of node
  reaches it by name at each call, so a default change strands nothing.
