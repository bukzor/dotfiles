---
label: FORKS_MOOT
standing: bare
verify: model-policy.d/probe-pathways.sh
why:
  - ./turn-step-reroutes-every-request.md
  - ./forks-are-deferred.md
---

# Forks are governed by `turn.step`, with no denial

A fork starts on its parent's model (its metadata says `model: inherit`), but
each of its requests passes through `turn.step`, so the policy reaches it and
no fork needs refusing.
