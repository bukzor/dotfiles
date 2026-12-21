# open-questions.kb

Decisions an agent made, or questions it could not settle, that the user
should rule on later but that need not block work. One file per decision,
named for what is being decided.

Belongs here: a choice the user owns (a value, a scope, a name, a one-way
door) that an agent made provisionally or could not make. The body says what
was decided or asked, the alternatives, and what is affected if it is
overruled.

Does not belong: anything an agent may settle on its own license, from the
record, or by a check (`Skill(review-open-questions)`). Work items go in
the owning repo's `.claude/todo.md`.

Scope: decisions spanning repos or the user's standing instructions. A
decision about one repo's work goes in that repo's own open-questions.kb
(e.g. `~/claude/pc-forensics/open-questions.kb/`).

When the user rules, record the ruling in the register where it governs,
then delete the file here.
