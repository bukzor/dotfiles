---
label: NO_STUTTER
standing: bare
force: should
why:
- code-reads-into-english.md
- choose-each-names-import-mode.md
---

# A qualified name does not repeat its module

A name used through its package does not repeat the package's word: the
call site already says it. A name pulled in a la carte needs that word
(`errors.UserError`).
