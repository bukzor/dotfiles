---
label: NODE
standing: agent
ontology:
  - bare names
  - default node
  - global tools
non-claim-tokens:
  - PATH
  - HOME
  - PREFIX
  - VOLTA_HOME
  - MISE_OVERRIDE_CONFIG_FILENAMES
  - MISE_OVERRIDE_TOOL_VERSIONS_FILENAMES
stale-when: "the dotfiles install, run, or rely on a node, an npm-sourced global tool, or a node version manager that no claim here accounts for -- or a bare `node` from `/` and from a project directory give different versions"
---

# node -- how the dotfiles manage node

**Design principle: rational** (`rational.md`). For node: every caller
behaves as if the machine had exactly one node, the default, and every
global npm tool ran on it.

In scope:

- the nodes on a host, and which one each caller reaches
- the default node's version, and the other versions fetched beside it
- pnpm and corepack, and the global npm tools `pnpm add -g` installs

A project under `~` may run its own node for its own scripts (PROJECT_NODE).
This record only promises that the project's choice never reaches the bare
names.

The **bare names** are `node`, `npm` and `npx`: what a shell, a
`#!/usr/bin/env node` shebang, or a global tool's bin stub reaches through
PATH. The **default node** is the version they reach. The **global tools**
are the packages declared in `~/.config/pnpm/global/package.json`, plus pnpm
itself.

The record has five rungs: `mission`, `goals`, `requirements`,
`architecture`, `components`.

Origin: `~/.claude/todo.kb/2026-11-29-000-port-node-from-volta-to-mise.md`.
Its handoffs (`.kb/`) carry the experiments, under
`~/trash/2026-11-29-mise-trial/001/`, that the claims cite as "verified".
It takes over the live commitments of three ADRs, which stay as written:
`../adr/2026-02-13-000-global-npm-tooling-management.md`,
`../adr/2026-08-27-000-pnpm-11-global-tooling-mechanism.md` and
`../adr/2026-09-10-000-corepack-self-hosted-via-pnpm-add-g.md`.
