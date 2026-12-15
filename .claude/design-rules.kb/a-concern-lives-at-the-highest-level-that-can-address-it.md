---
label: A_CONCERN_LIVES_AT_THE_HIGHEST_LEVEL_THAT_CAN_ADDRESS_IT
standing: user
force: should
---

# A concern lives at the highest level that can address it

Putting into a lower layer what a higher layer can already express adds no
capability; it conflates responsibilities. Before building a "missing"
feature, sort it: *not built yet* (expressible with what the layer above
has) or *missing support* (nothing above can carry it). Only the second
changes the lower layer.

Diagnostic: "the core has no story for X". Ask whether X can be written as
an ordinary client of the core.

Corollary: to find a minimal core, remove the feature and rebuild it on top.
If it rebuilds, it was never core.

> [!@bukzor] 2026-12-06/07, sensatim.
