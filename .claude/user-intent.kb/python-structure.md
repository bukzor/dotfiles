---
kind: means
status: active
why:
  - generalized-mvc.md
  - theory-of-revision.md
---

# Python polished until its structure shows

Repeated simplification of `bukzor-tea`'s `python/tea`, to find the design's
true structure: layers, facades, what can be removed.

> [!@bukzor] 2026-12-07, 4e9fdd2f: "my current aim is to hammer/polish the
> python till the internal structure reveals itself. my suspicion is the
> current represenation includes "too much" so hammering just moves lumps
> around rather than revealing extraneous material. if so, i further suspect
> that we want "layers" -- type universes that have restricted access to one
> anothers' types"

> [!@bukzor] 2026-12-06, 99cbdc4d: "My intent is to drive toward a
> api/representatio that's easy to formalize, easy to use, easy to reason
> about, but also practically useful."

It serves two goals: it advances the generalized MVC, and its revisions
(`measure/pairs.tsv`) are the theory of revision's data.

Work: python-rationalize (`python/.claude/rationalize.md`), python-layering
and layers-within-layers (closed 2026-12-09), typescript-port (follows the
Python).
