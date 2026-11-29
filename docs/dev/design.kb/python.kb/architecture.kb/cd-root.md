---
label: CD_ROOT
standing: user
verdict: rejected
why:
  - ../goals.kb/fix-the-config.md
authority:
  address: d1bf5615
  words: "that was the wrong solution. you worked around an outdated configuration rather than updating"
---

# ~~Run uv from `/` so that no pin applies~~

This ran uv from `/` to sidestep a stale `~/.python-version`, which broke
FIX_THE_CONFIG.
