---
label: HAND_ASK
standing: agent
why:
  - ./a-hand-started-session-pauses-on-a-starved-model.md
  - ./ui-ask-inside-turn-step.md
---

# A hand-started session is asked, once

The first time a hand-started session's own request is bound for a starved
model, `turn.step` holds it and asks: run on the substitution, keep the model,
or a model the owner types. The answer stands for the session until the meter
changes, and `$.ui.status` shows the model the session really runs on. Where no
one can answer (`-p`, dismissed), the substitution is used.

It catches every route in: a global default, `--model` from history, `/model`
mid-session, and the meter crossing 100% while the session runs. So no
distinction between an explicit choice and a default is kept.
