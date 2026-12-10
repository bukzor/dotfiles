---
label: STALL
standing: agent
why:
  - ./a-hand-started-session-is-asked-once.md
---

# An unanswered ask waits, and notifies

If the meter crosses while the owner is away, the session waits at its next
request, spending nothing, and `$.ui.notify` tells the owner. Declined: a
timeout falling back to the substitution, whose wait would count against the
hook's time limit.
