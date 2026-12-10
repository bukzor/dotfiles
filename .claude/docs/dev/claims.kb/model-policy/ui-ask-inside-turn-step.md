---
label: ASK_IN_STEP
standing: open
holder: agent
why:
  - ./a-mod-can-wait-on-an-answer.md
  - ./turn-step-reroutes-every-request.md
---

# `$.ui.ask` works from inside `turn.step`

A `turn.step` hook can hold its request, await `$.ui.ask`, and then send the
request on the chosen model. Closed by an interactive probe; `claude -p`
cannot answer.
