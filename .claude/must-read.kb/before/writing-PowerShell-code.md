# Before writing PowerShell code

Any `.ps1`, `.psm1`, or inline `powershell -Command` body longer than a
line, including a quick probe or harvester. Running it is
`./running-a-Windows-exe-or-PowerShell-from-WSL.md`.

> [!DRAFT] agent-authored 2026-12-21, vetoable. Tested that day in
> pc-forensics and bukzor-tools.

Before writing a function, look for it in the repo's
`packages/psgallery/`. What `~/.claude/design-rules.kb/reusable-code-lives-in-a-package.md`
calls reusable goes in `packages/psgallery/<Module>/`: `<Module>.psd1`
+ `<Module>.psm1`, with `<Module>.Tests.ps1` beside them. A probe
`Import-Module`s the module by path; it never copies a function out of
it, or out of another probe.

Lint and test with `./lint-and-test-powershell.ps1` at the repo root (from WSL). It
is a stub over bukzor-tools' `PSGalleryWorkspace`
(`~/repo/github.com/bukzor/bukzor-tools/packages/psgallery/`), which
fetches the Pester and PSScriptAnalyzer versions pinned in
`requirements.psd1` at the repo root; write tests for that Pester, not
the inbox 3.4. A repo without the stub gets one, never a copy of the
runner:

```powershell
#!/usr/bin/env powershell
Import-Module (Join-Path $PSScriptRoot '<relative path to bukzor-tools>\packages\psgallery\PSGalleryWorkspace') -Force
Test-PSGalleryWorkspace -Path $PSScriptRoot -PowerShell 5.1
```

`-PowerShell` names what the repo's code targets, `5.1` or `7`; the
tests run there. Pins go in `requirements.psd1`, as `'[x.y.z]'` (exact)
or `'[x.y.z, ]'` (minimum); a bare `'x.y.z'` is exact, so the runner
refuses it.
