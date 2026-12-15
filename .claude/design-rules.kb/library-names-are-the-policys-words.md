---
label: API_SPEAKS_POLICY
standing: agent
force: should
why:
- code-reads-into-english.md
- ../docs/dev/claims.kb/design/agents-consume.md
---

# A library's names are its policy's words

A library that carries a policy names its API in the policy's words --
`run` for an effect, `query` for a read, `plan` -- so a reader of either
finds the other. The words are chosen to read well at call sites; where
they disagree, the call site wins and the policy adopts its word.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
