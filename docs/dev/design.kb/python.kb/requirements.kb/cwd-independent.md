---
label: CWD_INDEPENDENT
standing: agent
why:
  - ../goals.kb/home-member.md
  - ../goals.kb/one-owner.md
  - ../goals.kb/rational.md
---

# The same interpreter answers from every directory

A project's `.python-version` governs that project only through uv (`uv run`,
the project's own venv), never the bare names. Otherwise `~/bin`'s 30-odd
`env python3` tools would change interpreter with the caller's directory,
and fail only in some directories.
