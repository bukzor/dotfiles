---
managed-by: Skill(llm-subtask)
status: open
cost-benefit-sweh:
  timebox:
    "@value": 0.5  # SWEh worth exploring before promoting or abandoning
  benefit-2w:
    "@value": 2.0  # SWEh value created over 2w if this pans out
---

# Agent tree roots self-organize into named, numbered tmux sessions

## The Idea

> [!@bukzor] 2026-12-21, sensatim: organizing tmux sessions is currently
> quite manual. When an agent finds itself the owner of a whole agent tree,
> with no agent owner of its own, that's a good time for it to create a new
> named tmux session and move itself into it -- a low number for itself,
> "major sessions" at multiples of ten. "Maybe."

## Potential Benefits

Session layout follows the work's structure without manual tmux upkeep.

## Open Questions / Unknowns

- What marks the occasion? Candidate: the first separate-session spawn from
  a session that no agent spawned (see
  `~/.claude/open-questions.kb/delegation-separate-sessions-vs-in-process-agents.md`).
- What the numbers order: priority, creation time, or project.
- Mechanics: `tmux new-session -d -s NAME`, then `move-window` the agent's
  own pane window into it; `tmux-spawn` for the children.

## Exploration Notes

## Next Steps (if pursuing)

> [!@bukzor] 2026-12-21, sensatim: do this next after the delegation routing
> (headful sessions for writers) is adopted. Design it once about five real
> session trees exist, about a week. The first version announces each window
> move in one line.

- [ ] Once about five session trees exist: survey them and the current tmux
  naming with the user, then settle the trigger and what the numbers order.

## Lifecycle

**Status:** Exploring
