---
label: NAMES_DIVORCE
standing: bare
why:
- python/CLASS_NAME_BARE.md
---

# Some names reach readers without their namespace

Whatever the import style, some names are read bare:

- a class's printed name (Python: `./python/CLASS_NAME_BARE.md`);
- a pytest fixture, looked up by bare name across every installed plugin;
- a command on `PATH`, one global namespace.
