---
label: USER_ERROR
standing: user
force: should
authority:
  address: c2c75d77
  words: stdlib is missing an exception type for 'error but not a bug, print a stderr
    message and exit with code $errno', so I add it myself.
  about: how a command reports a failure that is not a bug
---

# A failure that is not a bug is a UserError

A foreseen failure -- the code did its job and found something only the
user can fix -- is its own exception type: its message goes to stderr
with no traceback, and the command exits with its status.

> [!@bukzor] 2026-12-15, c2c75d77: "stdlib is missing an exception type for
> 'error but not a bug, print a stderr message and exit with code
> $errno', so I add it myself."
