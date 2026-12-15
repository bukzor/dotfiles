---
label: TOTAL_FUNCTIONS_RAISE_ASSERTIONERROR
standing: user
force: should
---

# A total function raises AssertionError outside its bounds

Model a total function as one that raises `AssertionError`, and nothing else,
when given what it does not support. Whatever runs it can then tell three
outcomes apart:

- an assertion of a bound no type can carry: an outcome the model has;
- an assertion of a bound a type could carry: a typing defect, to retire;
- any other exception: a breach of totality, with nothing promised after.

Ideally the types leave no assertion to write. Without dependent types that
is not always feasible, so the assertion is the fallback, never the first
choice.

> [!@bukzor] 2026-12-07, sensatim.
