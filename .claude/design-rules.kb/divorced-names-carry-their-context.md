---
label: DIVORCED_NAMES_DISAMBIGUATE
standing: bare
force: must
why:
- code-reads-into-english.md
- ../docs/dev/claims.kb/design/names-divorce.md
---

# A divorced name says what it is and where it is from

A name that will be read without its namespace carries enough on its own
to be unambiguous at global scope. Its call site is the bare name, and
the reader there has nothing else.

> [!@bukzor] 2026-12-15, c2c75d77: "Where names will become divorced from their
> namespace, the name needs to carry sufficient disambiguation at global
> scope on its own."
