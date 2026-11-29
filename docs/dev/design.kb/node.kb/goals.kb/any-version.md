---
label: ANY_VERSION
standing: user
why:
  - ../mission.md
authority:
  address: "~/.claude/todo.kb/2026-11-29-000-port-node-from-volta-to-mise.md"
  words: "we need somthing 'on the order of' volta that lets us fetch bleeding edge and/or outdated node runtimes"
  about: what the node manager must be able to fetch
---

# Any node version can be fetched on demand

Bleeding edge, or old enough for bisecting and repros, on every host the
dotfiles support. Fetching one is separate from making it the default.

> [!@bukzor] 2026-11-29 -- each host's own package manager is not the
> answer: "these tend to be terribly behind."
