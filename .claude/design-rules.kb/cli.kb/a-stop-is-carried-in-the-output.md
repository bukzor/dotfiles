---
label: STOPS_ARE_DATA
standing: agent
force: should
why:
- read-stdin-write-stdout.md
---

# A stop is a value in the output

A stop or a branch decision travels as a record in the output stream, so
a chain of commands stays linear: later stages pass it through untouched.
An exit status or stderr alone does not carry it.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
