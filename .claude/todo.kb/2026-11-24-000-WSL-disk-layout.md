---
managed-by: Skill(llm-subtask)
status: planned
cost-benefit-sweh:
  timebox:
    "@value": 3
    rationale: |
      Mostly waiting: a 69G export to the HDD, then the import. Not much
      hands-on time. Path B (export and re-import) is the long one.
  benefit-2w:
    "@value": 4
    rationale: |
      If C: fills, the whole session crashes and work in flight is lost.
      Removing that one risk is most of the value. The ~45G freed on C:
      is a bonus.
---

# WSL disk layout

**Priority:** next time WSL can be restarted
**Complexity:** low. Mostly PowerShell commands. Every disk step needs
`wsl --shutdown`, so the user runs them, not an agent inside Alpine.
**Context:** findings and option verdicts are in
`./2026-11-24-000-WSL-disk-layout.kb/`

## Problem Statement

Alpine's vhdx lives on C:, an NVMe SSD with 82G free. The vhdx grows until
C: is full, which crashes the session, and it never shrinks back. D: is a
large but slow HDD.

Goals, in priority order:

1. Make running out of disk survivable.
2. Keep cold bulk files on D:.
3. Nice to have: let WizTree/WinDirStat see WSL's usage.

## Proposed Solution

> [!@bukzor] 2026-11-24, approved: "sounds good to me". The stale distros and
> Docker are to be removed once the user has looked at them ("my guess is all
> the other WSL and docker images are stale cruft, but i'd like to go have a
> look and verify").

The main fix is to **cap Alpine's virtual disk at 120G**, compact it, and
move it out of the Store app's `LocalState` folder. Uninstalling that app
would delete the folder, and the distro with it. Alpine's root stays on the
SSD.

Separately:

- the stale distros and Docker's leftovers are backed up to D: and then
  removed
- new distros default to `D:\WSL`
- cold blobs go to `D:\bulk` (`~/bulk`)
- sparse VHD and AppData redirection are rejected

Each option, with its reasons, is a file in `options.kb/`.

## Implementation Steps

The runnable plan is the handoff package at
`D:\claude-handoff\wsl-disk-layout.kb\` (`/mnt/d/claude-handoff/...`). It
has a README brief for claude.ai, step scripts with their logs, and an
evidence snapshot. The user runs it from PowerShell while WSL is down. Step
010 was dogfooded on 2026-11-24 and its log is in `logs\`.

- [ ] User runs handoff steps 010-080
- [ ] Fold `logs\` results back here: the outcome of step 030, which of
      050/051 was taken, and the free space on C:
- [ ] `ln -s /mnt/d/bulk ~/bulk`
- [ ] Deadlock project: move or delete the cold leftovers in `trash/`
      (8.5G)
- [ ] After a few weeks without problems: delete `D:\WSL\backup\*.tar`
- [ ] Consider tracking `C:\Users\worki\.wslconfig` in the Windows-home
      repo

## Success Criteria

- [ ] `df -h /` in Alpine shows a size no larger than what C: can actually
      hold
- [ ] Filling Alpine's disk produces ENOSPC in Linux and leaves Windows
      untouched. This follows from the cap; verifying it by actually filling
      the disk is optional.
- [ ] C: has 100G or more free after the work
