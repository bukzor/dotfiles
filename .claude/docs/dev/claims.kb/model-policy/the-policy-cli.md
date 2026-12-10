---
label: POLICY_CLI
standing: agent
todo: true
why:
  - ../model-policy.md
---

# `claude-model-policy`, the CLI over the policy

`claude-model-policy` keeps its state under `~/.local/state/claude-model-policy/`
and can:

- show the policy and the decision in force;
- set a substitution by hand (`set fable opus`) and clear it;
- turn automatic mode on or off.

A substitution set by hand outranks automatic mode. Substitutions chain: with
fable to opus and opus to sonnet, fable runs on sonnet.
