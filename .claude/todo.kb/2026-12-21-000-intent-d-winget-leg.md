---
managed-by: Skill(llm-subtask)
status: open
required-reading:
  - ~/.claude/plans/6701dad8-a6b2-4e95-b824-0eb88d6e4bdb-drafts/intent-d-windows-legs.md
  - ~/docs/dev/design.kb/intent-d.kb/architecture.kb/leg-vocabulary.md
cost-benefit-sweh:
  timebox: 2
  benefit-2w:
    "@value": 0.3
    rationale: >-
      The first increment declares four packages that are already installed,
      so it changes nothing today. It pays on a rebuild of this host or a
      new Windows machine; the fatal-MCE investigation makes a reinstall
      more likely than usual. Crosses threshold on a planned reinstall, a
      second Windows host, or once declaring the rest is worth an afternoon.
---

# intent.d winget leg

**Context:** design by planning agent `plan-intentd-legs`; the user
(2026-12-21): "This design is good (enough)"; the cost-benefit timing is the
agent's call.

## Settled (agent standing, veto invited)

- `winget.json`, winget's own import format; not `winget configure`. The
  planner's call; it has the context.
- Intents `powershell` and `crash-recorder` (the user: "sounds right").
- Package agreements accepted (`--accept-package-agreements
  --accept-source-agreements`). Declaring a package in a leg is the
  deliberate act; the prompt adds a blocking wait and no decision. Reverses
  the planner, on the user's rationale.

## Design still owed before building

- [ ] Offline when converged: compute missing packages from local state
  first (`winget list` with source auto-update off, or the uninstall
  registry keys) and touch the network only when something is missing.
  Verify which local query needs no network.
- [ ] Removal, as close to `uv sync` as is safe. Full authority (uninstall
  whatever is undeclared) is unsafe until the declaration is complete: 4 of
  61 installed packages would be declared, and runtimes (VCRedist, UI.Xaml,
  WindowsAppRuntime) are installed by other apps. Proposed: authoritative
  over what intent.d has declared. Record the last-applied set; uninstall
  what dropped out of it; report installed-but-never-declared as orphans.
  Graduate to full authority once the orphan report is empty apart from an
  explicit ignore list. Note the registry leg is presence-only today too.
- [ ] Exit code of a no-op `winget import` (unverified).

## Then

- [ ] Spawn an implementation agent with the plan and the design above.
