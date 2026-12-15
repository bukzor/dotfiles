---
label: SOLVE_THE_CLASS_NOT_THE_CASE
standing: user
force: should
---

# Solve the class, not the case

When a design treats one thing specially, name what makes it special. If the
answer is a matter of degree ("there are so many of them"), other things share
it: reject the special case and design for the class.

Diagnostic: a field, branch or parameter that exists for one named instance
(time, the clock, the admin user). Also its mirror, overfit: a rule drawn
from the one fault that was just fixed.

Example: a timestamp on every event, so that programs can read the time. Time
is only the densest of many sources that change faster than anyone wants to
handle; the generic answer is a declared sampling of any dense source.

> [!@bukzor] 2026-12-06, sensatim.
