---
label: REG_LEG
standing: user
todo: true
why:
  - ../goals.kb/intent-first-axis.md
  - ../architecture.md
authority: "session 469ad006, 2026-11-29 -- `agreed`, to one .reg leg per intent"
---

# Windows registry state is a leg: one `windows.reg` per intent

An intent that needs registry state carries it in its own `windows.reg`,
holding every key and value that intent needs. Declined:
one repo-wide `.reg` (consumer-first, the layout AXIS_CHOICE rejects)
and one file per registry entry (puts an open set on filenames, and
splits entries that only work together -- a ProgID, its command, and
the extensions that name it).
