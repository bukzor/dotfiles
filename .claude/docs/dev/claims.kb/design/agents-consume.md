---
label: AGENTS_CONSUME
standing: bare
---

# Agents run the owner's commands

Agents use the same commands the owner does. In measure2
(`bukzor-tea.git/measure2/`) a sitting starts by running
`uv run ratchet status`, `next`, `spend` and `lint`, and headless
managers drive the tree by calling `ratchet drive`. One surface serves
both kinds of reader, so its ergonomics are machine ergonomics too.
