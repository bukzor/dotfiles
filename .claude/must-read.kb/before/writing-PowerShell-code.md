# Before writing PowerShell code

Any `.ps1`, `.psm1`, or inline `powershell -Command` body longer than a
line, including a quick probe or harvester. Running it is
`./running-a-Windows-exe-or-PowerShell-from-WSL.md`.

> [!DRAFT] agent-authored 2026-12-21, vetoable. The command below was
> tested that day in pc-forensics.

Before writing a function, look for it in the repo's
`packages/psgallery/`. What `~/.claude/design-rules.kb/reusable-code-lives-in-a-package.md`
calls reusable goes in `packages/psgallery/<Module>/`: `<Module>.psd1`
+ `<Module>.psm1`, with `<Module>.Tests.ps1` beside them. A probe
`Import-Module`s the module by path; it never copies a function out of
it, or out of another probe.

Lint and test with `./lint-and-test-powershell.ps1` at the repo root (from WSL). It
fetches the Pester and PSScriptAnalyzer versions pinned in
`requirements.psd1` at the repo root; write tests for that Pester, not
the inbox 3.4.

Only pc-forensics has this toolchain. In any other repo, do
`~/.claude/todo.kb/2026-12-21-003-Shared-PowerShell-workspace-runner--at-the-second-consumer.md`
first, rather than copying the runner.
