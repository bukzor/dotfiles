---
label: USER_ERROR_IS_EXCEPTION
standing: agent
force: should
why:
- ../cli.kb/a-foreseen-failure-is-a-user-error.md
- ../cli.kb/a-function-and-its-main.md
---

# UserError subclasses Exception, not SystemExit

The exit status is applied by `main`, the only code that knows it is a
command. A `SystemExit` raised from the plain function would make the
function know it, and it slips past `except Exception` in callers, pools
and test harnesses.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
