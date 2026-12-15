---
label: COUNT_DATA_VARIANTS
standing: user
force: should
---

# Count data variants

The complexity metric for a design is how many distinct shapes its data can
take. Reduce that count as far as possible without breaking a use case.

Corollary: bending one format to serve two use cases normally beats keeping
two formats.

Diagnostic: a second format, schema, or mode is being added "for" a new use
case — first try adjusting the existing one to serve both.

The same count governs kinds of thing: types, module kinds, cases of a rule.

- **Derive the count, then fold.** Find the natural number of kinds from
  first principles before minimizing it; a count fixed in advance ("the one
  kind of X") is a guess. Then try each fold: put two that look alike under
  one type and ask what goes wrong. A fold that breaks nothing is taken.
- **A kind that resists a fold is often doing two duties.** Split them, and
  each half folds into a kind that already exists. A command that both causes
  something and awaits its result is a cause plus a subscription.

> [!@bukzor] 2026-12-06/07, sensatim: the two bullets. ([!DRAFT] the wording.)
