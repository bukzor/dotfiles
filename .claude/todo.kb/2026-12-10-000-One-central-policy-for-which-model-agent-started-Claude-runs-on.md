---
managed-by: Skill(llm-subtask)
status: in-progress
---

# One central policy for which model agent-started Claude runs on

**Priority:** high: the Fable weekly quota is nearly spent.
**Complexity:** a small CLI, a policy file, one or two hooks, tests.
**Context:** briefed 2026-12-10 by the coordinator session
`generalized-mvc-boss` (repo `bukzor-tea`), for an Opus sub-agent. The
sub-agent writes the record below the brief.

## Problem Statement

Agents choose the model their sub-agents run on, and they choose it badly
when a quota runs low. Telling each agent about quotas is no fix:

> [!@bukzor] 2026-12-10: "the purpose of different agents is to hold different
> contexts, without pollution or dilution" (of a message telling an agent the
> Fable quota). "what might be better (than teaching lower agents the vaguaries
> of how to pick model) is offering a reliable CLI that can be adjusted
> centrally by you. (and/or auto-adjusted by surrounding conditions)"

So the model is decided in one place, applied where agents launch Claude, and
no agent needs to know.

## Current Situation

- `~/.claude/agents/*.md` pin a model per agent type: `frontier--*` fable,
  `hard--*` opus, `routine--*` sonnet, `mechanical` haiku. The Agent tool's
  `model` parameter overrides the type's model.
- `~/bin/claude-usage-rate` prints, per quota meter (`weekly`,
  `weekly (Fable)`), the percentage used, the rate, and the projection at
  reset.
- `~/.claude/settings.json` already holds a PreToolUse hook that rewrites
  Bash calls, which is the precedent for rewriting a tool's input.
- Agents start top-level sessions through `~/bin/tmux-spawn` (commit
  `1870e00`), often as `tmux-spawn -n NAME -- claude ...`. Sessions the owner
  starts by hand are not to be governed.

## Proposed Solution

- A policy file and a CLI over it, `claude-model-policy` unless you find a
  better name. It shows the policy, sets a substitution by hand (`fable` →
  `opus`), and turns automatic mode on or off. A setting made by hand wins
  over automatic mode.
- Automatic mode: from `claude-usage-rate`, while a model's own meter is
  projected past 100% at reset, that model's requests run one tier down.
  It caches the reading for some minutes. On failure it keeps the last
  decision, and it never blocks a launch.
- Enforcement, with no agent told:
  - a PreToolUse hook on the Agent tool that sets `model` by the policy;
  - the same for Claude sessions that agents start. The mechanism is your
    call. One way is that `tmux-spawn` marks what it starts, and something
    keys on the mark. Mind the shell indirection, as in
    `tmux new-window ... bash -c '"$@"' - claude ...`.

## Implementation Steps

- [ ] Read the existing Bash hook, `claude-usage-rate`, and `tmux-spawn`.
- [ ] Policy, CLI, and automatic mode, with tests of the decisions.
- [ ] The Agent hook, and a live probe that a launched sub-agent really runs
      on the substituted model. The sub-agent transcript's `message.model`
      shows it. Probe with a cheap pair, such as `sonnet` → `haiku`, under
      `claude -p --settings SCRATCH.json`, and never request Fable.
- [ ] Coverage of agent-started sessions, probed the same way.

## Boundaries

- Write only new files (in `~/bin/`, and a hook script beside the existing
  one), `tmux-spawn`, and this file. Other uncommitted changes in the home
  repository are someone else's; leave them.
- Do not edit `~/.claude/settings.json`: the owner installs the hook after
  review. Put the exact snippet to add in the Final report.
- Commit your paths with `git commit-files PATHS -- -m MSG` in `~`, and do not
  push. Scratch goes in `~/trash/`.

## Success Criteria

- [ ] With the policy `sonnet` → `haiku`, a sub-agent launched under the hook
      with `model: sonnet`, or with a sonnet-pinned type, runs on haiku. The
      same holds for an agent-started session.
- [ ] With the policy cleared, nothing changes.
- [ ] Automatic mode decides from a recorded `claude-usage-rate` output, in
      tests, and degrades safely when the command fails.

## Open Questions

The open claims of the design ledger:
`grep -rl 'standing: open' ~/repo/github.com/bukzor/bukzor-agent-skills/claude-code-model-policy/docs/dev/claims.kb/`.

## Notes

Report in under 200 words: the paths, the settings snippet, the probes'
results, and anything open.

## Record

The design, the owner's rulings and the findings are the ledger
`~/repo/github.com/bukzor/bukzor-agent-skills/claude-code-model-policy/docs/dev/claims.md` and its claims. The design replaced the brief's PreToolUse
hook with one mod hook, `turn.step` (`DESIGN`, `BRIEF_DRIFT`). The system is
named `claude-code-model-policy`, its CLI included, and is a plugin of
`bukzor-agent-skills` (`POLICY_PLUGIN_HOME`), outside this brief's
Boundaries by the owner's rulings.

### Steps

- [x] Read the existing Bash hook, `claude-usage-rate`, and `tmux-spawn`.
- [x] Design with the owner, serialized to the ledger.
- [x] Probes: `TURN_STEP`, `INHERITED_ID`, `PROC_ENV`, `GUARD`, `ASK_IN_STEP`,
      `FORKS_MOOT`, all certified by the scripts in `~/repo/github.com/bukzor/bukzor-agent-skills/claude-code-model-policy/docs/dev/probes/`.
- [x] Where the plugin lives, and its name (`POLICY_PLUGIN_HOME`).
- [ ] Policy, CLI, and automatic mode, with tests of the decisions.
- [ ] The mod, and `tmux-spawn` (`TMUX_THREAD`).
