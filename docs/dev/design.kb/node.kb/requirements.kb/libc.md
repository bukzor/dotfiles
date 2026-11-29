---
label: NODE_LIBC
standing: agent
why:
  - ../mission.md
  - ../goals.kb/any-version.md
---

# Musl and glibc hosts each get a native node

Every node a host fetches is linked against the host's own libc. On a musl
host (Alpine, buck-win10), nodejs.org's official Linux builds are glibc-only
and fail under gcompat on `fcntl64`, as basedpyright's node did.
`~/.claude/sessions.kb/buck-win10.kb/python-on-path.kb/2026-11-29-005-scan-gcompat.py`
finds such binaries.
