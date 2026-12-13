---
kind: destination
status: stalled
---

# A generalized MVC

A pattern like MVC that applies to any subsystem, with a TEA-style library
as its first use. Repo: `bukzor-tea`
(`~/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git`).

> [!@bukzor] 2026-12-02, 8a5881f3:
>
> I want to talk about a generalization of "MVC" that can apply to any
> subsystem.
>
> Intended applications:
> - games
> - 3d programming
> - shaders?
> - UI
> - embedded systems
> - CLI
> - networking (think: erlang BEAM)
>
> Intended attributes: (these only need "proof of existence" not actual
> existence at version zero)
> - highly amenable to formal methods (and informal reasoning)
> - a valid alternative to elmlang TEA
> - portable: can implement (possibly with some loss of compile-time
>   typesafety) in many languages, including python, ts, C
> - specced: has a spec that can be easily checked against implementation

## Parts

- **Spec and formalization:** the mealy-machine framing (`docs/dev/mealy-kernel/`),
  the claims ledger (`docs/dev/claims.kb/`), the Lean formalization.
- **Implementations:** Python `python/tea`, the TypeScript port
  `typescript/`. C not started.
- **Applications beyond the library:** none yet.

[!DRAFT] 2026-12-13, af7217f3: stalled since 2026-12-09. Its means
(`python-structure.md`) closed their rulings; attention since went to
`theory-of-revision.md`.
