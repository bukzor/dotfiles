---
label: HOME_MEMBER
standing: user
why:
  - ../mission.md
authority:
  address: d1bf5615
  words: "we want ~/bin to behave 'as if' they participate in ~/.venv"
  about: which interpreter and packages the bare names give
---

# Every bare-name caller behaves as a member of the home workspace

`~/bin`'s tools, interactive use, and `python -m` calls all get the home
workspace's interpreter and its installed dependencies. A tool's needs are
declared once, in `~/pyproject.toml`.
