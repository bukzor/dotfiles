---
label: NODE_LATEST
standing: user
why:
  - ../mission.md
authority:
  address: "~/.claude/todo.kb/2026-11-29-000-port-node-from-volta-to-mise.kb/2026-11-29-001-node-ledger.md"
  words: "we use newest as long as it's unproblematic"
  about: the default node version
---

# The default node is the newest release, unless that release is a problem

> [!@bukzor] 2026-11-29 -- "we use newest as long as it's unproblematic".

A problem is a release that breaks a consumer the dotfiles rely on: pnpm,
corepack, a declared global tool, or mason's node-based tools. Only then
does the default stop at an older release, and only until the problem is
gone (DATED_PIN).
