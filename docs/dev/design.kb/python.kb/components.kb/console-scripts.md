---
label: CONSOLE_SCRIPTS
standing: agent
why:
  - ../architecture.kb/home-venv.md
---

# `~/.venv/bin` is on PATH, behind `~/bin`

`~/.envrc` adds it (`path_add PATH .venv/bin`), so the home workspace's
console scripts (`chatfs`) are commands. It sits behind `~/bin`, so its
`python` never answers a bare name.
