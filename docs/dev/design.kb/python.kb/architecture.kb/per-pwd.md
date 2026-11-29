---
label: PER_PWD
standing: user
verdict: rejected
why:
  - ../requirements.kb/cwd-independent.md
authority:
  address: d1bf5615
  words: "my rationalization: we want ~/bin to behave 'as if' they participate in ~/.venv"
  about: per-directory resolution versus the home workspace
---

# ~~Resolve the caller's directory pin on every call~~

`uv python find --system` per call is pyenv's model. It breaks
CWD_INDEPENDENT: `~/bin`'s `env python3` tools ran on 3.12 inside a
3.12-pinned project.
