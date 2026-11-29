---
label: LIB_IN_WORKSPACE
standing: open
why:
  - lib-pythonpath.md
  - ../goals.kb/home-member.md
---

# Should `~/lib/pythonpath` become part of the home workspace?

Today `bukzor.*` is importable only where the shell set `PYTHONPATH`, so cron,
runit, and editors launched outside a shell miss it, even though they run
the home interpreter. Packaging it as a workspace member, or a `.pth` in
`~/.venv`, would make HOME_MEMBER hold for every caller. Settled by the
owner's ruling.
