---
label: MODEL_POLICY
standing: user
authority:
  address: '11357623'
  about: what the policy is for
  words: >-
    offering a reliable CLI that can be adjusted centrally by you. (and/or auto-adjusted by surrounding conditions)
ontology:
  - starved
  - substitution
  - parent session
  - hand-started
  - pathway
non-claim-tokens:
  - ANTHROPIC_DEFAULT_SONNET_MODEL
  - ANTHROPIC_MODEL
  - API
  - BKZ_CLAUDE_PARENT_SESSION_ID
  - CLAUDECODE
  - CLAUDE_CODE_CHILD_SESSION
  - CLAUDE_CODE_PARENT_SESSION
  - CLAUDE_CODE_SESSION_ID
  - CLI
  - DRAFT
  - FAMILY
  - PATH
  - PID
  - TMUX_PANE
why:
  - ../claims.md
stale-when: Claude Code changes its model-selection or mods hooks, or the quota meters stop being per model
---

# Which model agent-started Claude runs on

The model a model request runs on is decided in one place, adjusted by hand or
automatically from the quota meters, and applied where requests are made. No
agent is taught about models or quotas.

> [!@bukzor] 11357623
>
> the purpose of different agents is to hold different contexts, without
> pollution or dilution ... what might be better (than teaching lower agents
> the vaguaries of how to pick model) is offering a reliable CLI that can be
> adjusted centrally by you. (and/or auto-adjusted by surrounding conditions)

Words this theory stipulates:

- a model is **starved** while its own quota meter is projected past 100% at
  its reset;
- a **substitution** maps a model to the one its requests run on instead;
- a session's **parent session** is the session whose tool call started it;
- a **hand-started** session is one with no parent session: the owner
  started it;
- a **pathway** is a route by which a request reaches a model that an agent,
  or an accident, chose.

The facts below are Claude Code 2.1.341's, read from its docs and probed on
2026-12-10. Two scripts in `model-policy.d/` re-run the probes, each with a
small mod rerouting sonnet to haiku: `probe-pathways.sh` (a tool call, a
sub-agent, a fork, a SendMessage resume, the inherited session id) and
`probe-ask.sh` (an interactive `$.ui.ask`, through `tmux-spawn`).

The brief that started this work:
`~/.claude/todo.kb/2026-12-10-000-One-central-policy-for-which-model-agent-started-Claude-runs-on.md`.
