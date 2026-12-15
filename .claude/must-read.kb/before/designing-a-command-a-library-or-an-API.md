# Before designing a command, a library, or an API

Choosing what a command takes and emits, what a function or package is
named, where an effect happens, or what a library offers its callers.

## Read

- every rule in `~/.claude/design-rules.kb/cli.kb/` when commands are in
  scope: `head -n999 ~/.claude/design-rules.kb/cli.kb/*.md`
- the root rules whose titles bear on the design:
  `ls ~/.claude/design-rules.kb/`
- the language's own, `~/.claude/design-rules.kb/python.kb/` and so on

Write the caller's code first, then the names.

## When NOT to trigger

- A change inside a body that keeps every name, argument and output as is.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
