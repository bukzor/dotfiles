---
managed-by: Skill(llm-subtask)
status: open
required-reading:
  - ~/.claude/design-rules.kb/reusable-code-lives-in-a-package.md
  - ~/.claude/open-questions.kb/ecosystem-directory-names.md
  - ~/.claude/plans/6701dad8-a6b2-4e95-b824-0eb88d6e4bdb-drafts/plan-for-review.md
cost-benefit-sweh:
  timebox: 3
  benefit-2w:
    "@value": 0.5
    rationale: >-
      Every agent that opens bukzor-tools or chatfs learns the old
      packages/<name>/ shape and repeats it. Cost is churn if the policy
      moves again; bukzor-tools depends only on rulings the user made
      2026-12-21 (pypi, one level even when single-ecosystem, dir = dist
      name), so it is stable now. chatfs also depends on the Rust name.
---

# Ecosystem directory naming, then migrate chatfs and bukzor-tools

The user ruled both migrations yes (2026-12-21); this todo is the "when".

- [ ] bukzor-tools to `packages/pypi/` (public repo; the user: "yes").
  Inventory is in the plan above: workspace glob, README links,
  `mutate.py`, one cross-package path, editable `uv tool` reinstalls,
  `git-localhost-store-install` rerun. One implementation agent, after the
  pc-forensics reorganization finishes. No fleet: six packages, one repo.
- [ ] Settle the Rust ecosystem name (open question above).
- [ ] chatfs to `packages/{npm,pypi,crates}/`. Its 2026-05-21
  `rs-` prefix decision (`.claude/decision.kb/rs-dir-prefix-no-crate-prefix.md`)
  was never applied and carries no user marker. Its purpose, language
  visible in the path with unprefixed crate names, is what the ecosystem
  level provides; mark the decision superseded in the same change.
