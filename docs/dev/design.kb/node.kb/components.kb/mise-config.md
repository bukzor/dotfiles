---
label: MISE_CONFIG
standing: agent
todo: true
why:
  - ../architecture.kb/global-only.md
  - ../architecture.kb/newest-default.md
  - ../architecture.kb/other-nodes.md
  - ../architecture.kb/shims.md
---

# `~/.config/mise/config.toml`, tracked, is mise's whole configuration

    [settings]
    node.compile = false
    not_found_system_fallback = false
    shims.exclude = ["corepack"]
    tool_update.global_auto = true

    [tools]
    node = "latest"

- `node.compile = false`: NODE_COMPILE.
- `not_found_system_fallback = false`: a shim errors instead of running
  another node (OTHER_NODES).
- `shims.exclude = ["corepack"]`: COREPACK_SELF_HOSTED owns `corepack`.
- `tool_update.global_auto = true` and `node = "latest"`: NEWEST_DEFAULT.
  DATED_PIN edits the `node` line.
- `node.corepack` stays at its default, `false`, so mise never runs
  `corepack enable`.

It is mise's default global path (`MISE_GLOBAL_CONFIG_FILE` unset), on every
host. `mise use -g` and `mise settings set` rewrite it, so a change made that
way shows up in `git diff` for review.
