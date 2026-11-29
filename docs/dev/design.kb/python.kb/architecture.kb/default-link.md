---
label: DEFAULT_LINK
standing: user
verdict: superseded
why:
  - ../goals.kb/lazy.md
  - ../goals.kb/rational.md
authority:
  address: d1bf5615
  words: "sounds right to me."
  about: replacing the install-time link with a lookup on every call
---

# ~~uv's `--default` link answers the bare names~~

`uv python install --default` links one interpreter into `~/.local/bin`.
The link reads the directory's pin once, at install time, and is global
after that: a first run inside a 3.12-pinned project made 3.12 every
directory's python. It also goes stale whenever the configuration changes.
Superseded by HOME_VENV.
