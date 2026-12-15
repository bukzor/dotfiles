---
label: PACKAGE_PACKAGE_PY_IS_THE_PUBLIC_API
standing: user
force: should
---

# `{package}/{package}.py` is the public API

A package's public interface is the module that shares its name
(`from tea import tea`; `tea.Machine`), in place of `__init__.py`. Callers
then need no knowledge of the internals, and user code reads well.

- It holds what a caller is written with, whole, and nothing only a test uses.
- A test is its subject's sibling: `x.py` is tested by `x_test.py`.

> [!@bukzor] 2026-12-06, sensatim: "i plan to use it as my pattern for
> denoting public api, as a more rational alternative to __init__.py".
