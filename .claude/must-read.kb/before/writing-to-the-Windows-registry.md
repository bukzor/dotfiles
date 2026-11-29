# Before writing to the Windows registry

> [!DRAFT] agent-authored 2026-11-29, vetoable.

Any registry write from WSL or Windows: `reg.exe add|delete|import`,
PowerShell `Set-ItemProperty`/`New-Item` on `HKCU:`/`HKLM:`, regedit.

- **Back up first**: `reg.exe export <key> "$(wslpath -w ~/trash/...)\x.reg"`
  for each key you'll touch (whole `HKCU\Software\Classes` is ~17MB; fine).
- **Persistent state lives in a leg**: an intent's `windows.reg` under
  `~/.config/intent.d/` (its `CLAUDE.md` has the shape), applied by
  `~/bin/wsl-only/windows-reg-apply`. A live write is for experiments;
  fold whatever survives into the leg, then re-apply.
