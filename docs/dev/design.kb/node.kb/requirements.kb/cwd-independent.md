---
label: NODE_CWD_INDEPENDENT
standing: agent
why:
  - ../goals.kb/one-owner.md
  - ../goals.kb/rational.md
---

# The same node answers from every directory

A bare name gives the default node in `~`, in `/`, and in a project that
asks for another version by any file: `mise.toml` in any spelling,
`.tool-versions`, `.nvmrc`, `.node-version`, or `package.json`'s `engines`
or `devEngines`. A project file that the node manager cannot read (an
untrusted config) never makes a bare name fail.

The global tools' stubs run `node` by name, so they run wherever their
caller stands. Otherwise `pnpm`, `codex` or `prettier` would change node
with the caller's directory and fail only in some directories.
