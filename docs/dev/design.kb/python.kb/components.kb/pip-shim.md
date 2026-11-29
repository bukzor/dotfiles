---
label: PIP_SHIM
standing: open
why:
  - wrapper.md
---

# What should `pip` be?

`~/bin/shim/pip` and `pip3` run `python -m pip`, and `~/.venv` has no pip, so
both fail with "No module named pip". The two candidates are deleting them
or pointing them at `uv pip --python ~/.venv`. A `pip install` should change
`~/pyproject.toml` (`uv add`), not the environment alone, which argues for
deleting them. Settled by the owner's ruling.
