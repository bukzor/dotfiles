---
label: NVIM_HOST
standing: agent
why:
  - ../architecture.kb/home-venv.md
---

# nvim's python provider is the home environment's interpreter

`.vimrc.d/0005-nvim-providers.vim` sets `python3_host_prog` to
`~/.venv/bin/python3`, and pynvim is a dev dependency in `~/pyproject.toml`.
