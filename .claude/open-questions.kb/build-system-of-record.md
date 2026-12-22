---
species: veto
raised: 2026-12-22
default: "Buck2 is the plan of record (LLC stack since 2026-01-29); the 2025-09 Pants ADR is superseded"
---

# The build system of record is Buck2; the Pants ADR is superseded

The record disagrees with itself:

- `~/repo/mine/bukzor/doc/decisions/build-system.3.md` (2025-09-11,
  "Accepted", annual review in September, now overdue) adopts **Pants 2**
  and rules Buck2 out "Never" because its prelude needed a git submodule.
  That reason is obsolete: Buck2 now ships a bundled prelude.
- `private.bukzor-llc/strategy.kb/tech-stack.md` (status active) has listed
  "**Buck2** — build system" since the LLC's founding commit (02c8776,
  2026-01-29), four months after the Pants ADR: "Buck2 = handles complex
  builds, crate organization". That is the most recent explicit pick, so
  the Pants ADR looks superseded in fact, if not on paper.
- The user, 2026-05-15 (quoted in
  `prototype.chatfs/.claude/ideas.kb/2026-05-16-000-buck2-migration.md`):
  "I intend at some nebulous 'later date' to move my stuff onto Buck2."
- The 2026-06 template design on penguin
  (`bukzor.claude-sessions/penguin.kb/template-polyglot-monorepo-architecture.md`)
  makes "buck2 the cross-ecosystem unifying spine". Its reasoning of record
  is in `template.python-project/discourse.kb/` on penguin, not readable
  from buck-win10.

Still open after the 2026-12-22 sycophancy check:

- Buck2 or Bazel within the Starlark family. Bazel is stronger on carrying
  over to employers and clients, and on its rule ecosystem. Buck2 has the
  cleaner core, is faster, has BXL, and builds Rust at Meta.
- When to adopt one at all. The alternative is the native tools (cargo, uv,
  pnpm) plus a task runner, until a cross-language dependency edge forces a
  build graph.

  Partly answered 2026-12-22: Buck2 adopted for the dotfiles' fact
  builder ("let's bite the bullet with buck2, i think?"), per
  `private.bukzor-llc/strategy.kb/configuration-specialization.md`. That
  first use also leans the Buck2-or-Bazel question towards Buck2. For code
  repos, when to adopt stays open.

Affected: the Pants ADR's status (superseded or not), the template repo's
Buck2 todo, and the specialization layer's build-system adapter. That
adapter's design does not depend on the answer: the layer sits below any
build system.
