---
label: TEST_AT_SEAMS
standing: agent
force: should
why:
- ../no-mocks-of-your-own-code.md
- a-function-and-its-main.md
- programs-chain-their-own-commands.md
---

# Tests call the plain function, and check the adapters

Tests call the plain function directly, on data fixtures, and one check
covers every adapter: each `main` is a declared command, and each declared
command is a `main`. Fakes remain only for vendor binaries, placed first
on `PATH`.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
