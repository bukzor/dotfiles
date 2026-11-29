---
label: OVERRIDE_ENV
standing: agent
todo: true
why:
  - ../architecture.kb/global-only.md
---

# `060-basics.sh` exports the two `MISE_OVERRIDE_*` variables that confine mise

    export MISE_OVERRIDE_CONFIG_FILENAMES=.mise-project-configs-disabled
    export MISE_OVERRIDE_TOOL_VERSIONS_FILENAMES=.mise-project-configs-disabled

They take the place of `VOLTA_HOME` in `.config/sh/env.d/060-basics.sh`. The
value is a filename no project uses, chosen to say why when it shows up in
`env`.

They have to be environment variables. Written as
`override_config_filenames` and `override_tool_versions_filenames` in
`~/.config/mise/config.toml`, neither had any effect (verified 2026-11-29,
mise 2026.11.15). `ignored_config_paths` cannot do this job, since `["/"]`
or `["~"]` ignores the global config too, and then the shim fell through to
apk's node.

A process that has the shims on PATH but not these variables still lets a
project's mise config steer a bare name. Both come from the same `env.d`
pass, so any process that inherits that environment gets both.
