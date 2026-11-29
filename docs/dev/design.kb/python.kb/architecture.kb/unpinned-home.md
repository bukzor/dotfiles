---
label: UNPINNED_HOME
standing: user
why:
  - ../goals.kb/latest.md
  - ../goals.kb/fix-the-config.md
authority:
  address: d1bf5615
  words: "git -C ~ rm -f .python-version"
  about: "pin `latest`, or un-pin"
---

# `~` carries no `.python-version`

With no pin, uv picks the latest release it has. uv has no `latest` pin
value: it warns "Ignoring unsupported Python request" and acts as though
there were no pin. `requires-python` in `~/pyproject.toml` is the floor, and
uv ignores a global pin (`uv python pin --global`) that falls below it,
without a warning. A `~/.python-version` would also be inherited by every
project under `~` that has no pin of its own.
