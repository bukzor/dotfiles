---
label: UV_OWNS
standing: agent
why:
  - ../goals.kb/one-owner.md
  - ../requirements.kb/libc.md
---

# The bare names reach only uv-managed CPython

uv picks the build that matches the host's libc. The distro's
`/usr/bin/python3` stays for the OS and its packages. Homebrew's python is a
dependency of other formulae, kept installed but unlinked
(`brew unlink python@3.15`). Its dependents reach it through `opt/`, and on
PATH it would win the bare names, and mason would pick it up as well.
