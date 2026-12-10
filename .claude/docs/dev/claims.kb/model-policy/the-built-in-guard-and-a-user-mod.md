---
label: GUARD
standing: bare
verify: model-policy.d/probe-pathways.sh
---

# The built-in guard does not skip a user-loaded mod here

On this login, the hooks of a mod loaded with `--plugin-dir` run, `turn.step`
included. The docs class a mod the user installs with one loaded by
`--plugin-dir`, so an installed mod's hooks run too.
