---
label: DEFAULT_NODE
standing: agent
todo: true
why:
  - ../architecture.kb/global-only.md
  - ../requirements.kb/cwd-independent.md
---

# A script reaches the default node as bare `node`, or `mise which node` for a path

Under GLOBAL_ONLY, a bare `node` is the default from any directory, so a
script needs no query. One that needs the executable's path (to record it,
or to hand it to a program that won't search PATH) uses `mise which node`,
which gives `~/.local/share/mise/installs/node/latest/bin/node` while the
config asks for `latest` (verified 2026-11-29). This takes the place of
`volta which node`.
