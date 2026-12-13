# user-intent.kb

The user's goals, above any one project: what they want for itself (a
destination), and what they want for what it serves (a means). One file per
goal; `why:` links a means to what it serves. Shape and frontmatter:
`../user-intent.jsonschema.yaml`.

## What belongs

- A goal that spans or outranks a project, with where its work lives
  (repos, sessions) and its status.
- The user's words that establish or change it, quoted:
  `[!@bukzor] DATE, SESSION-ID: "..."`. An agent's inference about a goal is
  marked `[!DRAFT]`, dated, and vetoable.
- A goal's parts start as sections of its file. A part becomes its own file,
  with `why:` to the parent, once it collects rulings of its own.

## What does not

- A project's own mission and goals: they live in its design docs; point at
  them.
- Session records (`../sessions.kb/`), tasks (`../todo.kb/`), how to
  communicate with the user (`../user-preferences.kb/`).

## Using it

How to check work against this kb, and keep it true:
`../reference.kb/reconciling-work-with-user-intent.md`.
