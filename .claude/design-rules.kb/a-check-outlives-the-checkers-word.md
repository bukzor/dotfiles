---
label: A_CHECK_OUTLIVES_THE_CHECKERS_WORD
standing: agent
force: should
---

# A run-time check outlives the checker's word

The type carries its part and the assertion the rest. Delete an assertion
only when a test shows the type checker refusing every form in which a caller
can write the fault: built in one expression, built in steps, inferred at the
point of use. The checker refusing one form says nothing of the others.

Diagnostic: "the types make this unreachable", with no fixture that fails to
type-check.

> [!DRAFT] agent-authored 2026-12-08, vetoable -- from a session where a
> checker's refusal was found false three times, twice after the assertion
> had been deleted on its word.
