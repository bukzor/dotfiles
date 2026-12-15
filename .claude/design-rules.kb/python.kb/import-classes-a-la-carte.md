---
label: CLASSES_A_LA_CARTE
standing: bare
force: should
why:
- ../choose-each-names-import-mode.md
- ../divorced-names-carry-their-context.md
- ../../docs/dev/claims.kb/design/python/CLASS_NAME_BARE.md
---

# Classes are imported a la carte, so their names stand alone

A class's name leaves its module whenever an instance is printed, so it
is named to stand alone and imported that way:
`from bkz.errors import UserError`, never `bkz.user.Error`.
