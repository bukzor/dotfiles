---
managed-by: Skill(llm-subtask)
status: deferred
cost-benefit-sweh:
  timebox: 2
  benefit-2w:
    "@value": 0.1
    rationale: >-
      One consumer today, so sharing saves nothing yet. The moment a second
      repo takes up packages/psgallery, it is worth more than a copy, which
      would fork the runner and its pins.
---

# Shared PowerShell workspace runner, at the second consumer

**Trigger:** a repo other than pc-forensics creates `packages/psgallery/`,
or any second repo wants `lint-and-test-powershell.ps1`. Do this first;
copying the runner is the mistake. Fired from
`../must-read.kb/before/writing-PowerShell-code.md` and the package rule. Prior-art survey, 2026-12-21:
`~/.claude/plans/6701dad8-a6b2-4e95-b824-0eb88d6e4bdb-drafts/ps-workspace-prior-art.md`.

- Mostly precedented: a pinned requirements file, a private tools directory
  on `PSModulePath`, then PSScriptAnalyzer and Pester (PSDepend, Sampler,
  PowerShellBuild). New: several modules in a polyglot repo, 5.1 as the
  runtime with 7 as the fetcher, and a repo on `\\wsl.localhost`.
- Adopting Sampler or PowerShellBuild costs one module per repo, a build
  step, 3-5 more pinned modules, and the one-command property.
- The planner suggests extracting to a dotfiles `PATH` script rather than a
  Gallery module. That conflicts with PACKAGE_HOME ("Deployment calls the
  package; it does not hold the code"): settle it then, probably as a
  package whose console entry dotfiles only wraps, as with crash-index.
- The `packages/*/*` layout check moves out of pc-forensics' `kb-check.sh`
  to a shared command when a second repo (e.g. `~/claude/deadlock`) gets a
  check entry point.
