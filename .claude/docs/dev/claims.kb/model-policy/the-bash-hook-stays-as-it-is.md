---
label: NO_BASH_HOOK
standing: user
authority:
  address: '11357623'
  about: editing bash-preamble.py to export the policy
  words: >-
    No. If we eventually go that route, i'd want to first insert a composition layer
---

# The Bash hook stays as it is

`~/.claude/hooks/bash-preamble.py` is not extended to carry the policy. Doing
so would first need a layer composing separately written Bash hooks, and that
road leads to parsing bash.

> [!@bukzor] 11357623
>
> No. If we eventually go that route, i'd want to first insert a composition
> layer, allowing multiple bash-hooks to be written separately. But that way
> lies madness, is my intuition. We'd need to start parsing bash, which is
> never a good sign.
