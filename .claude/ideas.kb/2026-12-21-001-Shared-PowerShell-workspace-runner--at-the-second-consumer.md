---
managed-by: Skill(llm-subtask)
status: open
---

# Shared PowerShell workspace runner, at the second consumer

Promote when a second repo needs `lint-and-test-powershell.ps1` (today:
pc-forensics only). Prior-art survey, 2026-12-21:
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
