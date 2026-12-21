# When a Windows task must run before logon, or as SYSTEM

A scheduled task, service, or recorder that must work with nobody logged
in: before autologin completes, at a stuck sign-in screen, or under a
service account. Also when a design is about to choose SYSTEM "to be safe".

> [!@bukzor] 2026-12-21: "all tasks run as me / what used to be SYSTEM is
> elevated-me / we explicitly defer pre-login tasks till M$'s eventual
> solution", with this trigger "to reconsider/re-implement our policies if
> we have a genuine need".

Every task runs as worki: elevated ("run with highest privileges", only
when logged on) where it needs admin. This host autologs on, so logon
follows boot within seconds, and nothing recorded so far needed the gap.

The reason: PowerShell 7 ships only as a per-user MSIX, which SYSTEM cannot
run by name (PowerShell#27565, #27562). Reconsider when either:

- a real need appears: evidence lost because a task waited for logon. Name
  that loss in the proposal; "might be needed" is not one.
- Microsoft closes the SYSTEM gap: #27562 closes, or a Windows with
  PowerShell 7 built in (announced for the release after 26H2) reaches this
  host. The 7.6 LTS MSI, supported until 2028-11-14, is the bridge if a real
  need comes first.

Background: `~/claude/pc-forensics/.claude/todo.kb/2026-12-21-002-Can-a-SYSTEM-scheduled-task-run-PowerShell-7.md`.
