---
label: REG_APPLY
standing: user
why:
  - ../components.md
  - ../architecture.kb/registry-leg.md
authority: "session b3f648d2, 2026-11-29 -- `I'd rather see: an unconditional design that works regardless of setting OR a fail-fast design that fails with a intellitgibile error when it would do the wrong thing (incl. quietly failing)`; of windows-reg-apply: `do just one thing. this should be a thin-as-possible wrapper on the .ps1`"
---

# `~/bin/intent.d-apply` imports every `windows.reg` in one elevated call

Registry legs are imported once, not sourced per process, so they have
an applier rather than an entry point. `intent.d-apply` passes every
`windows.reg` to `~/bin/wsl-only/windows-reg-apply FILE...`, which only
converts paths for `~/lib/wsl-only/windows-reg-apply.ps1`. That script
always elevates (one UAC prompt), so no leg's hive is inspected: HKLM and
HKCU legs import alike. Elevation as an account other than the desktop
owner's would put HKCU writes in the wrong hive, so it stops before any
import; a failed import stops the run and names the file.
