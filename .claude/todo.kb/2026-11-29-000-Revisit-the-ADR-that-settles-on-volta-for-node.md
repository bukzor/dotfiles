---
managed-by: Skill(llm-subtask)
status: in-progress
---

# Revisit the ADR that settles on volta for node

**Priority:** Medium. Nothing is broken on a host that already has a node,
but a fresh Alpine host can't get past `setup/volta.sh`, and volta will only
decay from here.
**Complexity:** Mostly research and an ADR. The migration itself is a few
scripts.
**Context:** `~/.claude/sessions.kb/buck-win10.kb/python-on-path.md`, section
"Node: volta can't work here". The gcompat scan in that entry's `.kb/`
found the breakage.

## Problem Statement

`docs/dev/adr/2026-02-13-000-global-npm-tooling-management.md` gives volta
one job: managing the node version. That choice no longer holds up:

- Upstream's README says "Volta is unmaintained", recommends mise, and links
  issue #2080. The last release is v2.0.2 (2024-12-05).
- Volta ships only glibc Linux binaries, and the nodes it installs are
  nodejs.org's official Linux builds, which are also glibc-only. On a musl
  host (buck-win10, Alpine on WSL) both fail under gcompat: volta on
  `__res_init`, and node on `fcntl64`, as seen with basedpyright's node.

> [!@bukzor] 2026-11-29: each host's own package manager is not the answer;
> "these tend to be terribly behind. i don't think this is feasible,
> generally. we need somthing 'on the order of' volta that lets us fetch
> bleeding edge and/or outdated node runtimes."

## Current Situation

- buck-win10 gets node from apk's `nodejs` 24.14.1, and pnpm 12.8.1 and
  corepack are self-hosted in `~/prefix/pnpm/bin`. `~/.volta/bin` is a dead
  v2.0.2 install that has never installed a node here.
- Other hosts (penguin on Debian, macOS) run volta as the ADR describes.
- Places that depend on volta:
  - `setup/volta.sh`
  - ADR 2026-08-27-000 (`bin/corepack` via `volta which node`)
  - ADR 2026-09-10-000 (`volta fetch` for side-by-side nodes)
  - `.config/sh/env.d/060-basics.sh` (`VOLTA_HOME`)
  - `.config/sh/env.d/900-path.sh`
  - `.claude/CLAUDE.md`'s "Available tools" line

## Requirements

- Fetch any node version on demand: bleeding edge, or old enough for
  bisecting and repros.
- Work on glibc Linux, musl Linux (x86-64), and macOS.
- Pin a machine default, and allow side-by-side versions without changing
  that default, which is what `volta fetch` was used for.
- Give `bin/corepack` a stable way to resolve "the default node".
- Be maintained, or small enough to own outright (the same rule as the
  `sub` todo, 2026-07-26-000).

## Implementation Steps

- [~] Shortlist the candidates and check each one's musl story on buck-win10
  itself, not from documentation alone:
  - [x] mise (upstream's recommendation): works on buck-win10 (2026-11-29),
    see "Trial findings" below
  - [ ] fnm
  - [ ] pnpm's own node management (`pnpm env`, or `devEngines.runtime` in
    pnpm 11+), which would make pnpm the single authority for both node and
    the global tools
  - [ ] nvm / n (fallbacks)
- [x] Find where musl node builds come from: unofficial-builds.nodejs.org
  covers linux-x64-musl for every major from v8.16.0 (2019) through v26.13.1
  (2026-11-11), one day behind nodejs.org's newest stable.
- [ ] Record the decision as a claims ledger,
  `docs/dev/design.kb/node.md` plus `node.kb/`, shaped like `python.kb/`. ADRs
  are no longer written; claims.kb replaced them. The ledger states the
  choice, the musl mechanism, and what replaces `volta which node` and
  `volta fetch`. It also converts the live commitments of ADRs 2026-02-13-000,
  2026-08-27-000 and 2026-09-10-000 into claims, with volta's role as a
  struck claim.
- [ ] Migrate: update `setup/`, the `env.d` files and `bin/corepack`. Remove
  `~/.volta` on each host.

## Open Questions

- Should a node-version manager be pnpm's job (so one tool owns node and the
  global tools), or a separate tool's (so pnpm itself can be bootstrapped)?

## Success Criteria

- [ ] A fresh Alpine host and a fresh glibc host each install both the
  latest node and an old LTS through the chosen tool, and both versions run.
- [ ] No dotfiles path references volta.

## Notes

- The gcompat scan,
  `~/.claude/sessions.kb/buck-win10.kb/python-on-path.kb/2026-11-29-005-scan-gcompat.py`,
  can check a candidate's binaries and the nodes it installs before you
  commit to that candidate.

## Trial findings: mise on buck-win10 (2026-11-29)

The trial's state is in `~/trash/2026-11-29-mise-trial/`, kept apart from
the real mise directories by the `MISE_*_DIR` variables.

- Volta's README and pinned issue #2080 (2025-11-14) say the maintainers
  recommend mise, which most of them now use.
- mise v2026.11.15's static musl binary, with `MISE_NODE_COMPILE=false`,
  installed node 26.13.1 and 18.20.8 in 5.5s. Both are linked against
  `/lib/ld-musl-x86_64.so.1`, and both ran `fs.openSync` and a DNS lookup
  (the `fcntl64` and `__res_init` paths that failed under gcompat).
- brew's mise bottle (2026.11.14) is a glibc build that runs on brew's own
  `ld.so`. It still detected the host's musl libc and installed
  `node-v22.23.5-linux-x64-musl`, so the chain brew → mise → node holds on
  musl hosts, like brew → uv and brew → rustup.
- `mise install node@X` installs without activating anything. That covers
  what `volta fetch` was used for. mise's own warning says so: "installed
  but not activated".
- Caveats:
  - Until mise 2027.8.0, mise compiles node from source on Alpine by
    default (`all_compile=true`). The config has to set `node.compile =
    false`.
  - unofficial-builds publishes no signature, so mise checks only the
    SHASUMS from that same host.
  - mise manages many languages, so it has to be kept from answering for
    python, which uv owns (ONE_OWNER). Check how its shims and idiomatic
    version files behave before choosing between shims and `mise activate`.
