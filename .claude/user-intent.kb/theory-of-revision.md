---
kind: destination
status: active
---

# A theory of revision

A theory of which of two versions of code is better, and why: one that
predicts the user's verdicts beforehand and runs with no human judging, so
unsupervised agents can use it to guide refactoring and redesign. Its first
test bed is `bukzor-tea`: `measure/` (failed, kept as evidence) and
`measure2/` (the re-attempt).

> [!@bukzor] 2026-12-13, af7217f3, told the measure was not blocking the
> generalized MVC: "I understand. I want this theory of revision though, for
> myriad purposes."

> [!@bukzor] 2026-12-11, sensatim (measure-explainer's wording; the user, of
> it: "the objective is mine certainly. make it so, please."): what the work
> is for is a theory of what simpler means, one that says beforehand what the
> owner will judge. (`measure/CLAUDE.md`)

> [!@bukzor] 2026-12-12: the goal's name moves from "simple" to **lower
> cost of change**. (`measure/goals.md`, which holds the rest of the user's
> requirements on it)

## Parts

- **A scorer computed from code:** `measure/src/`, on basedpyright.
- **A formal theory with prices and predictions:** `measure/formalization.md`.
  The three-price version failed 4 of its 9 committed predictions.
- **Ground truth:** the user's verdicts on pairs of revisions (the pairs come
  from `python-structure.md`'s work). Agent-made counts and agent-cost pilots
  were ruled out on 2026-12-12 ("bunk, ill-conceived").
- **What the ground truth for cost of change is:** open; the next question in
  `measure2/` (`measure2/live-question.brief.md`).
