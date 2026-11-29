---
managed-by: Skill(llm-subtask)
status: done
blocked-by:
  - ./2026-11-29-002-repo-port.md
required-reading:
  - ./CLAUDE.md
  - ~/docs/dev/design.kb/node.md  # and node.kb/: what "done" looks like
  - ./2026-11-29-002-repo-port.md  # only its deviations and Open Questions
  - ~/setup/node.sh
  - ~/.claude/sessions.kb/buck-win10.kb/python-on-path.md  # section "Node: volta can't work here"
---

# buck-win10: switch node to mise live, retire `~/.volta`

**Parent:** <https:../2026-11-29-000-port-node-from-volta-to-mise.md> (wave 3,
step "Port")

## Problem Statement

Switch buck-win10 itself to the ported setup, and prove it against the
plan's Success Criteria for an Alpine host.

1. Run `setup/node.sh` for real.
2. In a fresh login shell, the bare names answer as the ledger says
   (`type -a node npm npx pnpm corepack`). The newest node and an old LTS
   both install, both run, and the old one leaves the default alone. Run
   the gcompat scan
   (`~/.claude/sessions.kb/buck-win10.kb/python-on-path.kb/2026-11-29-005-scan-gcompat.py`)
   over mise's installs.
3. The cron view matches: `env -i HOME=$HOME sh -lc '...'` reaches the
   same `node`, `pnpm` and `corepack`. `bin/pnpm-upgrade-g` passes its
   smoke test.
4. Node's consumers here still work: nvim's mason tools that run on node
   (basedpyright among them) and `claude`, if it is a pnpm global. Report
   any consumer that still reaches apk's `/usr/bin/node`.
5. Move `~/.volta` into `~/trash/`. Then update the two records that
   mention it: the session entry's `~/.volta` item, and
   `.claude/todo.md`'s item about corepack's shims being symlinks into
   `~/.volta/tools/image/node/` (check whether its premise still holds,
   and close or reword the item). `.claude/todo.md` holds others' unstaged
   edits: stage only your hunk. The session entry lives in a separate
   repo, the `~/.claude/sessions.kb` submodule: commit it there.

6. Once steps 2-4 pass, remove apk's `nodejs` and `npm`, as the ledger's
   OTHER_NODES says. First confirm that no other apk package requires
   them. If you can't get root without asking, leave them and report.
   Then rerun the `type -a` check from step 2.

**Scope (only these files):** `~/.volta` (moved), the live mise state
`setup/node.sh` creates, apk's `nodejs` and `npm`, `~/.claude/sessions.kb/buck-win10.kb/python-on-path.md`
(its `~/.volta` item), `.claude/todo.md` (that one corepack item), this
handoff file.

## Steps

- [x] 1. `sh -lc ~/setup/node.sh`: exit 0 (log `~/trash/003-node-sh.log`)
- [x] 2. `type -a`: node/npm/npx are mise shims, pnpm/corepack in
  `prefix/pnpm/bin`. node 26.13.1; `mise install node@20` -> 20.20.2 musl
  runs, default stays 26.13.1 (also from `/`). gcompat scan of
  `~/.local/share/mise/installs`: 2 ELF, 0 glibc, 0 BROKEN
- [x] 3. `env -i HOME=$HOME sh -lc`: node v26.13.1, pnpm 12.23.0, corepack
  0.36.0; `pnpm-upgrade-g` smoke test "ok" (twice)
- [x] 4. consumers (below)
- [x] 5. `~/.volta` -> `~/trash/volta-2026-11-29`; records updated
- [x] 6. `sudo -n apk del npm nodejs` (passwordless sudo; `apk info -r`:
  only npm required nodejs); `type -a` rerun clean

## Decisions

- Left `mise install node@20` in place (old LTS side-by-side proof).
- Session entry: marked the ADR-revisit item `[x]` and dropped `~/.volta`
  from the leftovers item, rather than deleting prose.

## Open Questions

- `claude` is `~/.local/bin/claude` (native musl build), not a pnpm global.

## Final report

All six steps pass. Consumers: prettierd, vim-language-server and
vscode-json-language-server (`#!/usr/bin/env node`) now reach mise's node
(prettierd runs); basedpyright runs on its own musllinux `nodejs_wheel`,
not PATH node. No tracked file names `/usr/bin/node`, and `/usr/bin/node`
no longer exists, so no consumer reaches apk's. apk also purged its
deps (icu, simdutf, ada, ...). Records: `.claude/todo.md` corepack item
closed (premise gone; stubs are plain files naming `node`); session entry
in the `~/.claude/sessions.kb` submodule.
