---
label: IMPORT_MODE
standing: bare
force: must
why:
- code-reads-into-english.md
- ../docs/dev/claims.kb/design/import-shapes-call-site.md
---

# Each name's import mode is chosen with its name

For each piece of an API, decide whether it is pulled in a la carte or
used through its package name, and name it for that form. A call site
cannot be named for until its form is known.

> [!@bukzor] 2026-12-15, c2c75d77: "For each bit of api, need to decide whether it
> will/should be 'pulled in ala carte' or via its package name."
