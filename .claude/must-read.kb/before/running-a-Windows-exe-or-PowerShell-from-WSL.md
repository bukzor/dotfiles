# Before running a Windows .exe or PowerShell from WSL

This applies to any Windows program called from WSL (`reg.exe`,
`winget.exe`, `cmd.exe`, `powershell.exe`, ...), any `.ps1` script, and any
Windows step that needs admin rights.

## Any .exe: detach stdin

> [!DRAFT] agent-authored 2026-11-29, vetoable. Tested that day with
> reg.exe, cmd.exe, where.exe and powershell.exe.

WSL interop forwards stdin to every Windows program, and the program
consumes it whether or not it reads it. `Bash()` passes your command to
bash on stdin, so an `.exe` there swallows every *later line* of the
command. Those lines never run, and nothing reports it: their output is
simply missing. Commands later on the *same* line are already parsed, so
they survive. This also happens inside `$(...)`.

So give every `.exe` call `</dev/null` unless it is on the command's last
line. `~/bin/wsl-only/powershell` does this itself.

## PowerShell: use the shim

> [!@bukzor] 2026-11-29: Just use the `$PATH` `powershell`
> (`~/bin/wsl-only/powershell`). It keeps the caller's working directory,
> which is the right behavior.

- Run a script with `powershell script.ps1 [args]`, or give the script the
  shebang `#!/usr/bin/env powershell`, make it executable, and run it.
- Run inline code with `powershell -Command '...'`.
- For admin rights, put `#Requires -RunAsAdministrator` in the script. The
  shim then runs it through `sudo.exe` (inline mode: one UAC prompt, and
  output and exit code come straight back).

> [!DRAFT] agent-authored 2026-11-29, vetoable. Each workaround below was
> tested that day and found unnecessary.

Don't add:

- `-ExecutionPolicy Bypass`: `\\wsl.localhost` is in the Intranet zone
  (`~/.config/intent.d/wsl-share-in-intranet-zone/`), so RemoteSigned runs
  WSL scripts as local.
- `-NoProfile`: no profile file exists.
- `cd /mnt/c`, copying a script to `%TEMP%`, `-EncodedCommand`, or
  `Start-Process -Verb RunAs`: under `sudo.exe`, an elevated `-File`
  reads `\\wsl.localhost` scripts fine.
- `| tr -d '\r'` or `</dev/null`: the shim already strips CRs and detaches
  stdin.

Call `powershell.exe` directly only to pipe data into PowerShell, because
the shim detaches any stdin that isn't a terminal.

> [!DRAFT] agent-authored 2026-12-21, vetoable. Tested that day.

PowerShell 7 (`pwsh.exe`) ignores the zone map above: it puts any
dotted UNC host in the Internet zone, so RemoteSigned refuses an
unsigned script or module under `\\wsl.localhost\`. Name the same file
as `\\wsl$\...` (no dot) and it runs as intranet, still with no
`-ExecutionPolicy Bypass`.

> [!DRAFT] agent-authored 2026-12-21, vetoable. Tested that day.

For PowerShell 7, use `pwsh` (`~/bin/wsl-only/pwsh`, the same shim by
another name): `pwsh script.ps1`, or the shebang `#!/usr/bin/env pwsh`.
It passes the script as `\\wsl$\...`. Code the script itself loads must
use `$PSScriptRoot`, which is then `\\wsl$\` too; a path relative to the
working directory is still `\\wsl.localhost\` and is refused.
