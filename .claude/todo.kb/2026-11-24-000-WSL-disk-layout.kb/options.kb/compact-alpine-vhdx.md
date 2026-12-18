# Compact Alpine's vhdx when needed

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **adopt**, as an occasional
> manual step.

Deleting files doesn't shrink the vhdx. `wsl --shutdown; wsl --manage Alpine
--compact`, run from PowerShell, gets the space back. Right now that is
about 30G (`../findings.kb/vhdx-inventory.md`). With the 120G cap in place,
compacting becomes routine housekeeping rather than an emergency. Do it
after a big delete, or when C: gets tight.
