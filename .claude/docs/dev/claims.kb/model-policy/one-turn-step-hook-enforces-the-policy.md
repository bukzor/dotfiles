---
label: DESIGN
standing: agent
why:
  - ../model-policy.md
  - ./hook-affordances-over-a-path-shim.md
  - ./the-bash-hook-stays-as-it-is.md
  - ./a-resumed-sub-agent-is-a-pathway.md
  - ./agent-spawn-cannot-retarget-a-resume.md
  - ./turn-step-reroutes-every-request.md
---

# One `turn.step` hook enforces the policy, on every pathway

One mod, with one `turn.step` hook, reads the policy before each model request
and reroutes it when a substitution applies. It covers sub-agents (typed,
general, forks), resumed sub-agents, and the requests of agent-started
sessions, and it reads the policy live.

Declined: a PreToolUse hook on the Agent tool, or a mod's `agent.spawn`, which
decide once at spawn and miss resumed runs; launch-time environment
variables, which `NO_BASH_HOOK` and `NO_SHIM` rule out as carriers.
