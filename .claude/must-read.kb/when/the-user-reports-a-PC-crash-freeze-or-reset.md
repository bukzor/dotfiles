---
triggers:
  - read: ~/claude/pc-forensics/CLAUDE.md
---

# When the user reports a PC crash, freeze or reset

The user says the PC (Windows host `BUCK-WIN10`) crashed, reset, froze, ran
unusably slow or rebooted on its own. The same occasion covers work on its
forensic tooling: the crash-recorder, the sensor or perf-counter loggers, the
monit health checks, the WHEA/MCE decoders and the DWM/VRAM watcher.

> [!@bukzor] 2026-12-21: such work has a home, `~/claude/pc-forensics`.

> [!DRAFT] agent-authored 2026-12-21, vetoable.

- Work there: its incident kbs, techniques, environment facts and packages
  are the prior art. Look for a recurrence of a known incident before opening
  a new one.
- If this session's cwd is elsewhere, say so in your first reply: a session
  started in `~/claude/pc-forensics` keeps its transcript with the work.
- A new incident's kb is `Skill(incident-forensics)`'s skeleton copied to
  `~/claude/pc-forensics/incidents.kb/YYYY-MM-DD-slug/`, not under
  `~/.claude/sessions.kb`; the session entry's Addenda point at it.
- First commands: `crash-index | tail -n 3` and
  `monit -c ~/.config/monit/buck-win10.monitrc status`.
