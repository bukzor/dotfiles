---
label: RATIONAL
standing: user
why:
  - ../mission.md
authority:
  address: d1bf5615
  words: "is this setup rational? ... I like to see some core part of the doc emphasize our 'rational' standard as the design principle"
  about: the standard every claim in this record is held to
---

# The design principle: every behavior follows from a recorded decision, and from nothing else

The setup is **rational** when you could predict any Python behavior on any
host from this record alone. Concretely:

- **One owner per name.** Each command name has one owner, so which program
  answers it is never a question of PATH order.
- **Only intended inputs.** What a name resolves to depends only on inputs
  chosen on purpose: never the caller's directory, the order things were
  installed in, or which formula happened to pull in a dependency.
- **The configuration states the choice.** The fix for a wrong answer is the
  configuration, never code that works around it.
- **Nothing snapshots a choice that can change.** A value frozen at install
  time goes stale; resolve it when it's used.
- **A dependency lives where it is declared.** What the dotfiles' code needs
  is in `~/pyproject.toml`, not in an environment variable or a stray
  install.

A claim here that violates this standard is a defect in the design, however
well it works today.
