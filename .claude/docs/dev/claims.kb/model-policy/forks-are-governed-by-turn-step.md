---
label: FORKS_MOOT
standing: open
holder: agent
why:
  - ./turn-step-reroutes-every-request.md
  - ./forks-are-deferred.md
---

# Forks are governed by `turn.step`, with no denial

A fork starts on its parent's model, but each of its requests passes through
`turn.step`, so the policy reaches it and no fork needs refusing. Closed with
`TURN_STEP`'s probe, by a fork's request rerouted.
