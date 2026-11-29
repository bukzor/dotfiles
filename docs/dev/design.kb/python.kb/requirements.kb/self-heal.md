---
label: SELF_HEAL
standing: agent
why:
  - ../goals.kb/lazy.md
---

# A broken environment is repaired by the next call

The next bare-name call restores a missing interpreter, a missing
environment, or an environment whose packages were removed. A call never
rewrites `~/uv.lock`. An environment rebuilt without its packages is the
failure seen twice on 2026-11-27 and 2026-11-29; both times it broke
nvim's python provider.
