---
label: DRIFT
standing: bare
---

# Two code paths for one act can differ

A printed "equivalent command" and the in-process call that actually ran
are two code paths, so they can differ in argv, stdin, environment or
working directory. A command that is the only path cannot differ from
itself.
