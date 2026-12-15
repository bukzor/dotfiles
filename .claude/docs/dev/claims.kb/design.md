---
label: DESIGN
standing: agent
ontology:
- effect
- query
- plan
- surface
- seam
- call site
- divorced name
stale-when: a claim here binds one repository rather than how this operator designs
  commands, libraries, and the prose that governs them
non-claim-tokens:
- CLAUDE
- PATH
---

# How commands, libraries and their governing prose are designed

The goals and facts that the operator's technical policy derives from,
kept so that whoever next amends a design rule, a style guide, or a
library plan has the reasons in view. The policies resting on them are in
`~/.claude/design-rules.kb/`, whose `why:` fields point here.

Words this theory fixes:

- **effect** -- an act that writes, spends, or launches.
- **query** -- a read that changes nothing.
- **plan** -- the effects a command would perform, as replayable argv,
  complete before any is performed.
- **surface** -- the commands a party can run.
- **seam** -- a place a command boundary belongs: a process boundary, a
  file handoff, or a point where the owner may rule.
- **call site** -- an expression where code uses a name, in the form
  its import gives it.
- **divorced name** -- a name read without its namespace.

Python-specific claims sit under `design/python/`.
