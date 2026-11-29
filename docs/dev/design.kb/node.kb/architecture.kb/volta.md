---
label: VOLTA
standing: user
verdict: superseded
why:
  - ../goals.kb/any-version.md
  - ../requirements.kb/libc.md
authority:
  address: "~/.claude/todo.kb/2026-11-29-000-port-node-from-volta-to-mise.md"
  words: "let's commit the plan then get to work porting off volta onto mise"
---

# ~~volta manages the node version~~

`docs/dev/adr/2026-02-13-000-global-npm-tooling-management.md` gave volta
this one job. Volta is unmaintained (its README, issue #2080; last release
v2.0.2, 2024-12-05) and ships glibc Linux builds only, and the nodes it
installs are glibc-only too, so on a musl host neither runs. Superseded by
MISE_OWNS.
