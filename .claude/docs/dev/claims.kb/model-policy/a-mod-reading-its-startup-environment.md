---
label: PROC_ENV
standing: open
---

# Can a mod read its process's startup environment?

The parent rule needs the variables the `claude` process started with. A mod
has no Node APIs; `$.fs.read('/proc/self/environ')` or `$.process.run` reading
the parent's `/proc` entry are the candidates. A probe closes it.
