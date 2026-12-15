---
label: READ_STDIN_WRITE_STDOUT
standing: agent
force: should
why:
- ../../docs/dev/claims.kb/design/structured-data.md
- ../../docs/dev/claims.kb/design/agents-consume.md
---

# Read data from stdin, write JSON lines to stdout

A tool's data flows in on stdin and out on stdout, one JSON value per line.
Traces, logs and messages go to stderr. Args configure behavior; they are not
data. This is what lets tools compose: `a | b | c`, `a | jq`.

- Several output files: take a target directory, never a path per file.
- Exit 0 is success, 2 is usage. Each other nonzero status names one kind of
  stop, defined in one place every consumer reads.
- A vendor tool that speaks only prose gets one adapter command that emits
  JSON; nothing else parses its prose.

Diagnostic: a consumer that greps or regexes another tool's stdout.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable: the bullets.
