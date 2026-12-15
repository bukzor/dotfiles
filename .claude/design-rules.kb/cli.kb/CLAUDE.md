# Command Design Rules

Design principles for command-line tools and scripts meant to compose in
shell pipelines.

- Data flow, argument conventions, exit/error discipline
- Effects: preview, plans, tracing
- How commands are built from plain functions, and tested
- Bias toward Unix-filter composability
- Applies to any language a pipeline stage is written in (sh, Python, …),
  not just bash
