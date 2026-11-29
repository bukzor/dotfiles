---
label: LIBC
standing: agent
why:
  - ../mission.md
---

# Musl and glibc hosts each get a native build

The interpreter, and any binary wheel it installs, matches the host's libc.
On a musl host (Alpine, buck-win10), a glibc build runs only through
gcompat, which lacks symbols (`fcntl64`, `__res_init`).
`~/.claude/sessions.kb/buck-win10.kb/python-on-path.kb/2026-11-29-005-scan-gcompat.py`
finds such binaries.
