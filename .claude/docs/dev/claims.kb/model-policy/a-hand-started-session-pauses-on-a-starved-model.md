---
label: HAND_CONFIRM
standing: user
authority:
  address: '11357623'
  about: what a hand-started session on a starved model should do
  words: >-
    can we get a "pause, then amend/confirm" behavior? perhaps? even --model fable tends to accidentally enter via history
---

# A hand-started session pauses on a starved model, to amend or confirm

A hand-started session about to run on a starved model pauses so the owner can
amend or confirm the model. Both routes to Fable are accidents in practice: a
global default set by `/model`, and `--model fable` recalled from shell
history. On 2026-12-10 `~/.claude/settings.json` had `model:
claude-fable-5-2[1m]`.

> [!@bukzor] 11357623
>
> Even in this case, I often see that i've accidentally, unintentionally set
> my global-default model to "fable".

> [!@bukzor] 11357623
>
> can we get a "pause, then amend/confirm" behavior? perhaps? even --model
> fable tends to accidentally enter via history
