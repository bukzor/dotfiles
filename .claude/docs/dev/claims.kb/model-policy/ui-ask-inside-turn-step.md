---
label: ASK_IN_STEP
standing: bare
verify: model-policy.d/probe-ask.sh
why:
  - ./a-mod-can-wait-on-an-answer.md
  - ./turn-step-reroutes-every-request.md
---

# `$.ui.ask` works from inside `turn.step`

A `turn.step` hook can hold its request, await `$.ui.ask`, and send the
request on the chosen model. The question shows as "Ask · Plugin" with the
options and "Type something else", and Enter takes the first option.
