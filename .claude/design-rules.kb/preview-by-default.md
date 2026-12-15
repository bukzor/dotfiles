---
label: PREVIEW
standing: user
force: should
why:
- ../docs/dev/claims.kb/design/owner-parity.md
- ../docs/dev/claims.kb/design/three-costs.md
authority:
  address: c2c75d77
  words: preview by default and atomic plans -- Yes, this is a super broad design
    policy that probably deserves to be spelled out.
  about: whether effects are previewed by default
---

# An effect is planned before it is performed

A command's effects form a plan, and printing the plan is the default.
Performing them is running that plan unchanged, opted into explicitly:
`cmd | bash` and `cmd --write` run the same argv lines.

> [!@bukzor] 2026-12-15, c2c75d77: of "preview by default and atomic plans": "Yes,
> this is a super broad design policy that probably deserves to be
> spelled out."
