---
label: TURN_STEP
standing: open
holder: agent
---

# `turn.step` reroutes any single model request

A mod's `turn.step` hook fires before every request Claude Code sends to the
model: the main session's, and each sub-agent's (`e.agentId` set), resumed ones
included. `yield* next({ ...e, model })` sends that request to another model.
The docs say so; a probe closes it by rerouting a request mid-conversation,
with tools in play, and finding the transcript's `message.model` changed and
the turn intact.
