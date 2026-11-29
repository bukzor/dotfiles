---
label: FIX_THE_CONFIG
standing: user
why:
  - latest.md
  - rational.md
authority:
  address: d1bf5615
  words: "you worked around an outdated configuration rather than updating. instead: update ~/.python-version"
  about: where the version choice lives
---

# The version choice lives in uv's configuration, never in wrapper code

When the bare names give the wrong version, the fix is the configuration
uv reads. Code that steers uv around that configuration is the defect.
