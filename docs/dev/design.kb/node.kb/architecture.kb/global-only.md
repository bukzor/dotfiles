---
label: GLOBAL_ONLY
standing: agent
todo: true
why:
  - ../goals.kb/one-owner.md
  - ../requirements.kb/cwd-independent.md
  - ../../python.kb/goals.kb/one-owner.md
---

# mise reads its global config and no project's

mise loads `~/.config/mise/config.toml`, and nothing from the directory it
runs in or that directory's parents. That one file lists only node, so mise
installs nothing else and its shims cover only node's executables: python
stays uv's (python's ONE_OWNER) with no deny-list of other languages.

By default a project steers the shims (verified 2026-11-29, mise
2026.11.15):

- `mise.toml`, `.config/mise.toml`, `mise/config.toml`, `mise.local.toml`
  and `.tool-versions` each changed a bare `node`'s
  version in their directory.
- An untrusted `mise.toml` carrying `[env]` made a bare `node` exit with an
  error there.
- `.nvmrc`, `.node-version` and `.python-version` were ignored: mise reads
  idiomatic version files only for the tools named in
  `idiomatic_version_file_enable_tools`, empty by default.
- `package.json`'s `engines` and `devEngines` were ignored.

Pointing `override_config_filenames` and `override_tool_versions_filenames`
at a name no project uses stopped all of them, and the global config still
applied (OVERRIDE_ENV).
