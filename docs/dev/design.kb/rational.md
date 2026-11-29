---
label: RATIONAL
standing: user
authority:
  address: d1bf5615
  words: "is this setup rational? ... I like to see some core part of the doc emphasize our 'rational' standard as the design principle ... promote 'rational' to parent 'design' scope"
  about: the standard every design record in the dotfiles is held to
---

# The design principle: every behavior follows from a recorded decision, and from nothing else

The dotfiles are **rational** when you could predict any behavior they produce,
on any host, from their design records alone. Concretely:

- **One owner per name.** Each name the environment resolves (a command, a
  variable, a configuration key) has one owner, so the answer is never a
  question of search order.
- **Only intended inputs.** What a name resolves to depends only on inputs
  chosen on purpose, never on the caller's directory, install order, or
  whatever a dependency happened to pull in.
- **The configuration states the choice.** When the answer is wrong, fix the
  configuration that states the choice. Code that works around it is the
  defect.
- **Nothing snapshots a choice that can change.** A value frozen at setup
  time goes stale; resolve it when it's used.
- **A dependency lives where it is declared.** What a piece of the dotfiles
  needs is declared beside it, not supplied by ambient state.

Each subsystem's record says what this standard means for that subsystem. A
claim that violates it is a design defect, however well it works today.
