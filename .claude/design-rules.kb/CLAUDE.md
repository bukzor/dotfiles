# Design Rules

Principles for code, API, and type design — abstraction, naming, comment
hygiene, API shape. Language-agnostic at root; language-specific in nested `.kb/`.

## Collections

- `design-rules.kb/*.md` — language-agnostic
- `cli.kb/` -- commands: their I/O, effects, plans, and tests
- `python.kb/` -- Python-specific
- `redo.kb/` -- redo build rules
- `rust.kb/` — Rust-specific

## What belongs

- Actionable principles about naming, abstraction, API shape
- Derived from actual sessions, not theoretical

## Efficiency

Entries are read by LLMs on every relevant session. Optimize for token cost:
- Elide ambient knowledge (things a capable model already knows)
- No "Source" sections — provenance has near-zero value at read time
- Prefer terse framing with code examples over prose explanations
- If removing a sentence wouldn't cause mistakes, remove it

## After a design session

Not every session produces rules. Only capture when a principle was discovered
or refined. Present candidates to user for scoping before writing.

Look for: direction changes, corrected mistakes, resolved ambiguity,
recurring gotchas. Generalize from the specific decision to the transferable
principle.

## Entry format

Each entry is a policy claim (`Skill(llm-claims-kb)`; schema
`*.jsonschema.yaml` beside each collection): `label`, `standing`, `force`.
`why:` points at the goals and facts it derives from, usually in
`~/.claude/docs/dev/claims.kb/design/`; the body never cites them. Derive
before adding: a rule its premises settle is `standing: bare`.

- Positively-stated title (what to do)
- A diagnostic: how to recognize when this rule applies
- Code examples where applicable
