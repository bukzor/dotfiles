---
species: veto
raised: 2026-12-21
default: "registry's short name: pypi, npm, crates, psgallery"
---

# Names of the ecosystem directories, and the rule that generates them

The user, 2026-12-21: "pypi and npm are well chosen"; "is 'crates' a good
name? I'd be more likely to choose cargo, rust"; asks for a
language-agnostic rule and a way to prevent drift.

Candidate rules, and what each says for the four in use:

- **Registry name** (the index packages are published to, domain minus
  TLD): pypi, npm, crates, psgallery. Fits both data points.
- **Package-manager name**: pip or uv, npm, cargo, psresourceget. Fits npm
  only: no tool is called pypi, and Python has several managers.
- **Language name**: python, node or js, rust, powershell. Fits neither,
  and collapses ecosystems that share a language (pypi vs conda-forge, npm
  vs jsr).

Agent's pick: registry name. `packages/<x>/` says which index the package
is shaped for, and the registry is the one thing every client of that
ecosystem agrees on. `crates` is Rust's own word for both the unit and
its index.

Drift prevention: the design rule (`../design-rules.kb/reusable-code-lives-in-a-package.md`)
holds a closed table; a check that every `packages/*` child is in the
table can run wherever `llm.kb-validate` runs.

Gates: chatfs's migration (its Rust crates); not bukzor-tools (pypi only).
