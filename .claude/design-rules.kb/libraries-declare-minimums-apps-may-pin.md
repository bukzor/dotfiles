---
label: VERSION_SPECIFIERS
standing: user
force: should
why:
- reusable-code-lives-in-a-package.md
---

# Libraries declare minimum versions; applications may also pin

A dependency manifest offers both forms, as `pyproject.toml` does: a minimum
(`>=6.0`) and an exact pin (`==6.3.0`). A library declares minimums only, so
its callers can resolve together. An application may pin, where a
reproducible run is worth more than picking up fixes.

> [!@bukzor] 2026-12-21, sensatim (typo corrected): "I'd like to see them be optionally pinned
> vs minimum-requirement, as they are in pyproject.toml. In general, libraries
> are better served by minimum-reqs only, while apps have good use cases for
> both."
