---
label: TURN_STEP
standing: bare
verify: model-policy.d/probe-pathways.sh
---

# `turn.step` reroutes any single model request

A mod's `turn.step` hook fires before every request Claude Code sends to the
model: the main session's, and each sub-agent's (`e.agentId` set), a fork's and
a resumed sub-agent's included. `yield* next({ ...e, model })` sends that
request to another model, mid-conversation and with tools in play; the
transcript's `message.model` and the result's `modelUsage` show the new model,
and the turn completes as usual.
