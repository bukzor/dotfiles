---
managed-by: Skill(llm-subtask)
cost-benefit-sweh:
  timebox:
    "@value": 1.5
    rationale: |
      File-level estimate for a 9-item rollup, but mostly the versioned
      ~/.terminfo build dominates. Other items are pointers to issues
      handled elsewhere.
  benefit-2w:
    "@value": 0.5
    rationale: |
      Personal infra; terminfo doesn't change often. Modest payoff
      mostly preventing future-me from re-deriving the build.
---

Scope: `~` generally. For `~/.claude` scope, see `~/.claude/.claude/todo.md`.

- [ ] buck-win10 crash investigation: open items live in
      `~/claude/pc-forensics/.claude/todo.md`, which indexes each incident's
      `todo.kb/`. Next: the user's choice of setting
      (`incidents.kb/2026-12-07-fatal-mce-resets/todo.kb/choose-next-knob.md`).
- [ ] penguin, after pulling the 2026-12-18 monit split: `systemctl --user
      daemon-reload && systemctl --user restart monit`, then `monit -c
      ~/.config/monit/penguin.monitrc summary` lists root-filesystem,
      btrfs-unallocated, proc-readable, earlyoom, psi-oom-watch. The unit now
      reads `%H.monitrc`; `monitrc` is gone.
- [ ] penguin, before pulling the 2026-12-21 `git coop` change: `cargo install
      --git https://github.com/bukzor/git-coop`, then `cargo uninstall
      git-commit-staged`. The pre-push hook in `~/.gitconfig` now runs `git
      coop`, so without it every push fails with "'coop' is not a git command".
- [ ] <https:todo.kb/2026-09-22-000-migrate-config-sh-to-intent-d.md> -- after
      the three `standing: open` rulings in `docs/dev/design.kb/intent-d.kb/`

- [~] <https:todo.kb/2026-11-29-000-port-node-from-volta-to-mise.md>
      -- volta is unmaintained and glibc-only; mise replaces it (passed the
      musl trial 2026-11-29)

- [ ] Decide how `llm.kb-validate` and `llm-claims-kb-*` reach `PATH` now that
      `llm-kb`/`llm-claims-kb` are out of the home workspace (`2e57761`).
      They are gone: `~/.venv` was empty from 2026-11-27, and the
      2026-11-29 `uv sync` (python-on-path, buck-win10) didn't bring them
      back. Today nothing on PATH supplies them. Candidate: `uv tool install --editable` from
      `bukzor-agent-skills`. Owner's ruling first. Also: should `chatfs-cli`
      stay a home workspace member? See the 2026-10-01-000 devlog.

- [ ] `claude_code_archeology.session.Session.tips()` counts attachment
      records as tips (671 of them on one real session file, vs ~7 real
      conversation branches) — should filter to user/assistant, matching
      `tip_of()`'s approach; also `claude-branch-list --branches-only`
      doesn't print each branch's tip uuid, which is exactly what
      `claude-branch-extract` needs as input — found while rebuilding
      branch_extract.py 2026-07-24
- [ ] `claude-search` reports a JSONL line number but nothing in
      `claude-code-archeology` renders the records *around* one — reading a
      hit's context means writing a throwaway parser every time (did it again
      2026-08-21; that copy is `~/.claude/trash/peek.py`). Add a range view:
      `claude-jsonl-peek FILE --range LO HI`, or `--around N` on
      `claude-jsonl-display`.
- [ ] Verify (or drop) the belief that an older Claude Code version had a
      rewind/resume picker capable of switching among sibling branches of
      a branched chat — user recalls this from ~a year ago; 2.1.219's
      picker cannot (confirmed via binary inspection, `MessageSelector` in
      `docs/dev/devlog/2026-07-24-000-Claude-Code-branch-recovery--extract-by-leaf--not-by-carve.md`)
      but older builds weren't inspected — would need an old release
      tarball/changelog to check
- [ ] Add a `/must-read` command for llm-kb's `skill.kb/must-read.kb/` (must-read-kb-skill.md's other follow-up; the `skill.kb/must-read.kb/` dir itself already exists) — deferred
- [ ] Finish yaml-date-jsonschema's remaining follow-ups in `bukzor-agent-skills/llm-kb`: `finish-debolding-cleanup` (still ~40 bold instances across 8 files beyond `references/pattern-guide.md`, which is now fixed — not actually done despite earlier belief), `auto-migrate-scripts-for-kb-dirs`, `schema-migrate-string-pattern-to-date`
- [ ] Resolve `todo.kb/2026-06-03-001-commit-accumulated-dotfiles-changes.md`'s D6 held-review items: `bin/CLAUDE.md` (deleted uncommitted by another session — restore or finish rename?), `claudesh`/`finder.sh`/`scratch/python/`/`empty/` triage, `.envrc`/`profile.env` review, `.claude/claude-alignment-2026-04-29.{jsonschema.yaml,kb/}` commit-or-trash — NOTE: `bin/colortest17x17*` and `.zsh_profile` (formerly listed here too) are resolved: colortest17x17 merged clean in reunify task 004 (2026-07-13, no stray variant found), `.zsh_profile` deleted on both branches by reunify task 005 (2026-07-12, dead debug artifact)
- [ ] [todo.kb/2026-07-08-000-Reunify-dotfiles.md](todo.kb/2026-07-08-000-Reunify-dotfiles.md) — one lineage (2026-11-25): every host's `~` on main, origin holds `main` + `merged/*`, CI green. Open steps: `~/.claude/sessions.kb/buck-win10.kb/reunify-dotfiles-lineages.md`
  - [ ] each host: `git -C ~ status` clean, once peers commit their work in `~`
        (buck-win10's remainder, 2026-11-27: see the session entry's Open)
  - [ ] close the plan once the user is satisfied: record its commit range, `git rm -r` its kb
- [ ] [todo.kb/2026-06-03-001-commit-accumulated-dotfiles-changes.md](todo.kb/2026-06-03-001-commit-accumulated-dotfiles-changes.md) — 009 carried penguin's uncommitted state onto main uncommitted; close this with the reunify plan (and the D6 items above)
- [ ] buck-win10: trash the pnpm `claude` (`~/.local/share/pnpm/claude` + its package) once no session runs it; the native install in `~/.local/bin` replaces it (`installMethod: native`, reunify 006 [!DRAFT])
- [ ] buck-win10: delete `~/.local/bin/python` and `python3`, left by the
      dropped `uv python install --default`. First rebuild mason's basedpyright
      venv through `~/bin/python` (`:MasonInstall --force basedpyright`, from `~`).
      Its `pyvenv.cfg` `home` is `~/.local/bin`, and it is their last user.
      See `docs/dev/design.kb/python.kb/architecture.kb/default-link.md`.
- [ ] buck-win10: after the next WSL restart, confirm the AppData mount returns (`findmnt ~/.config/windows`; runit `windows-appdata` service, `8a0b0b2`)
- [ ] buck-win10: after the next Windows reboot, run
      `powershell ~/lib/wsl-only/key-events.ps1` and confirm
      `intent.d/windows-keybinds/` took effect (Left-Win `vk=0xA2`, Menu
      `vk=0x5B`, CapsLock `vk=0xA0`); then delete
      `C:\Users\worki\OneDrive\Desktop\scancode.reg` (backup:
      `~/trash/2026-11-29-keyboard-layout.before.reg`)
- [ ] Track Alpine's packages: `/etc/apk/world` (109 entries on buck-win10)
      is declared nowhere in the dotfiles, only as scattered `apk add` lines
      in `setup/alpine/`. Candidate: a tracked list that `setup/alpine/all.sh`
      feeds to `apk add`, as `setup/debian/apt.list` does for apt.
- [ ] `setup/alpine/all.sh` has not been run end to end: its `homebrew.sh`
      leg runs `brew update` and `brew doctor` (which may exit non-zero on
      warnings), and `brew bundle` applies the whole Brewfile. The `runit.sh`
      and `cron.sh` legs are in use on buck-win10.
- [ ] Under apk's redo, every `.do` script gets `/usr/bin` ahead of `~/bin`:
      redo prepends its own (realpath'd) directory to PATH
      (`/usr/lib/redo/env.py:99`), so the bare names there are the distro's
      (`python` is `/usr/bin/python`, `git` skips `~/bin/git`).
      `redo bin/python.checked` fails on it (5 assertions; the same check
      passes run directly). Candidate: install redo where its directory
      holds nothing else. Owner's ruling on the fix.
- [ ] `bin/python_check.sh` (committed 711b5ab as found) declares no
      dependency: its subject is machine state, so the 2026-12-13 [!DRAFT]
      in `default.checked.do` says it should `redo-always`. A bare call breaks
      running it directly, which the item above relies on.
- [ ] buck-win10: two `uv`s and two `rustup`s answer on PATH. Homebrew's uv
      0.13.10 shadows apk's 0.10.2, and UV_OWNS doesn't say which is meant;
      `~/.cargo/bin/rustup` shadows the Brewfile's `rustup`. Choose one owner
      per name and remove the other.
- [ ] `setup/alpine/wsl.sh` writes a `wsl.conf` with no `[boot]` runsvdir command, so a freshly provisioned distro never starts runit
- [ ] Build versioned `~/.terminfo` into the dotfiles repo
  - [ ] Decide repo layout (track `.tinfo` source vs. compiled `~/.terminfo/t/*` blob; symlink vs. deploy step)
  - [ ] Pin `tmux.tinfo` from upstream `tmux/tmux` at the tag matching brewed tmux (currently 3.5a)
  - [ ] `tic -xs tmux.tinfo` → `~/.terminfo/`
  - [ ] Wire deploy for new machines (Brewfile postinstall, `bin/` install script, or similar)
  - [ ] Document the upgrade flow: bump brew tmux → bump tag → re-fetch + re-`tic`
  - [ ] Verify: `infocmp tmux-256color` resolves to the `~/.terminfo` copy
  - Goal: pin terminfo to the tmux binary version so brewed-tmux + distro-ncurses can't drift.
- [ ] [todo.kb/2026-07-26-000-Evaluate-sub--patch-upstream--hard-fork--or-write-my-own.md](todo.kb/2026-07-26-000-Evaluate-sub--patch-upstream--hard-fork--or-write-my-own.md) — dogfood via chatfs, file the `--help` wart upstream, decide from the patch queue
- [ ] Delete `~/trash/git-localhost-store-dotfiles-copy/` (6.7M) once the
      packaged `git-localhost-store` has run a while without regret. It is
      the retired dotfiles copy of the tool plus untracked May-2026 migration
      artifacts, kept only for recovery; the installed system was verified
      before it was moved aside (2026-08-10).

- [ ] Delete `~/trash/pnpm-global-5-retired/` (820M) and `~/trash/pnpm-stubs/`
      once corepack-provided pnpm has run a few days without regret. The dir
      is pnpm 10's global root; the stubs are the four bin shims that pointed
      into it. Both were verified replaced before being moved aside
      (2026-08-27).
- [ ] Remove `~/prefix/npm/` — an empty scaffold (`lib/.gitkeep`) for a prefix
      nothing reads: `.npmrc` was deleted 2026-08-27 (pnpm 11 reads `.npmrc`
      for auth/registry only) and `npm` here is a shim to pnpm.
- [ ] `.config/sh/functions.sh` still sources `functions.d/*.sh` with a bare
      loop that reports nothing when a file fails. `source_dir` got that
      treatment 2026-08-27; this loop can't use `warn` because `warn.sh`
      loads last. Rename it `00-warn.sh`, or inline an `echo >&2`.
- [ ] Consider wiring `bin/cron-status` (or its callers) to call `bin/alert`
      on a failed job, so a cron failure pushes a real-time notification
      instead of waiting up to 15s for the tmux status-line poll, or being
      silent entirely outside tmux. `alert` is a push channel (see
      `docs/dev/user-attention.claims.kb/channels.kb/alert-push.md`) — its
      coverage is exactly its call sites, and cron currently has none.
      Awaiting a ruling, not a refactor: autonomous desktop notifications
      from a nightly cron job is a noise-level judgment call, found
      2026-09-17 while extending the user-attention ledger to cover `alert`.
- [x] corepack's `pnpm`/`pnpx` shims were symlinks into
      `~/.volta/tools/image/node/<version>/`, so a `volta install node` would
      strand them. Moot since 2026-11-29: volta is gone, and `pnpm`/`pnpx` are
      the stubs of the self-hosted corepack in `~/prefix/pnpm/bin`, plain files
      that name `node` through PATH (mise's shims), so no node upgrade strands
      them.
- [x] `pnpm-upgrade-g` had failed every night since 2026-09-07 (root cause:
      pnpm 12's native binary vs. corepack 0.34.0's hardcoded `bin/pnpm.cjs`
      assumption, upstream nodejs/corepack#775/#873, pnpm/pnpm#13018, plus a
      poisoned `~/.cache/node/corepack/v1/pnpm/12.3.4/` entry). Resolved
      2026-09-10: corepack is now self-hosted via `pnpm add -g corepack`
      (→0.36.0, shadowing volta's bundled 0.34.0 by PATH order) so it
      upgrades alongside pnpm itself going forward; poisoned cache cleared;
      `pnpm-upgrade-g` runs clean end-to-end (also fixed a pnpm-12 `[WARN]`
      stdout line breaking its `jq` parsing). Deliberately did *not* add
      self-heal logic to `pnpm-upgrade-g` for this — see
      `docs/dev/adr/2026-09-10-000-corepack-self-hosted-via-pnpm-add-g.md`.
      Separately, `cron-status.sh`'s "warn at shell start" turned out not to
      reach real usage (tmux panes here run 6-17+ days without a shell
      restart) — fixed by polling the same status files from tmux's
      status-right instead; see
      `docs/dev/adr/2026-09-10-001-tmux-status-bar-cron-alerting.md`.
- [ ] <https:todo.kb/2026-11-24-000-WSL-disk-layout.md> -- cap Alpine's vhdx
      so a full disk can't crash Windows; send cold data to D:
- [ ] Alpine homebrew follow-ups (buck-win10, 2026-11-23; brew now runs under
      `~/prefix/homebrew-ruby`, see `setup/alpine/homebrew-ruby.sh`):
  - [ ] On or after 2027-02-23, delete the two `delete-by` directories:
        `/home/linuxbrew/.linuxbrew/stray-brew-clone.delete-by=2027-02-23/`
        and `~/trash/ruby26.delete-by=2027-02-23/` (each has a
        `WHY-DELETE.md`).
  - [ ] Carry `bin/brew`, `Brewfile`, `.config/sh/env.d/300-homebrew.sh` and
        `setup/alpine/` to svelte-crostini, or confirm that branch is folding
        into main (reunify todo kept these files identical).
  - [ ] nvim's treesitter parser builds fail: the config needs a
        `tree-sitter` CLI. Likely `brew 'tree-sitter-cli'` in `Brewfile`.
  - [ ] `bin/brew` runs `brew-handle-gnubin` after installs; with the GNU
        stand-ins gone from `Brewfile`, check whether it still does anything.
  - [ ] `setup/alpine/homebrew.sh` on a fresh Alpine host is untested: there,
        `bin/brew` runs the official installer, which may not support musl.
  - [ ] `must-read.kb/when/surveying-the-homedir-for-an-artifact-type.md`
        points at `~/claude/homedir-archeology/`, absent on buck-win10.
- [ ] tmux session colors (`bin/tmux-color-auto`, 2026-11-25): checks left
      open. `~/.config/tmux-color-auto.tsv` holds penguin's current grid
      picks ([!@bukzor] 2026-11-25); `--seed TEXT` re-rolls one session.
  - [ ] In Windows Terminal, look at the grid (`tmux-color-auto --grid`)
        and add any unreadable cells to `VETOED`. The current vetoes are
        hterm's, re-reviewed on penguin 2026-12-08.
  - [ ] Check whether hterm draws a reverse row the same as the
        background row above it: compare a `reverse,fg=brightred` session
        with a `bg=brightred` one. If they match, drop the reverse `ROWS`,
        which leaves about 13 distinct cells instead of 27.
- [ ] Retire the dead `~/bin/alternatives/`: off PATH since d67dbce
      (2025-09-30), so nothing there takes effect; its tracked `vim` runs
      `lazyvim`, which has no config. `vim` is nvim again via the
      `~/bin/vim` symlink (restored 2026-11-29). Also fix
      `~/.local/share/alternatives/README.md`, which lists `vi/`, `gzip/`,
      `npm/` packages that don't exist (only `cc-toolchain/` does).


- [ ] <https:todo.kb/2026-12-21-001-Ecosystem-directory-naming--then-migrate-chatfs-and-bukzor-tools.md> — bukzor-tools after the pc-forensics reorg; chatfs after the Rust name
- [ ] <https:todo.kb/2026-12-21-002-Factor-the-language-agnostic-code-writing-policy--then-a-PowerShell-authoring-trigger.md>
- [x] <https:todo.kb/2026-12-21-003-Shared-PowerShell-workspace-runner--at-the-second-consumer.md> — bukzor-tools' PSGalleryWorkspace (2026-12-21); layout-check sharing still open
- [ ] <https:todo.kb/2026-12-21-000-intent-d-winget-leg.md> — below threshold; two design items owed

- [ ] `bin/alert-wsl`: call `pwsh`, not Windows PowerShell 5.1 ("latest only", 2026-12-21)

## Later

We haven't (yet) decided where to place these in the task queue.
Please read and consider slotting them.

- [ ] [todo.kb/2026-06-27-000-hoist-polyglot-monorepo-architecture-convention--values-to-personal-global-scope.md](todo.kb/2026-06-27-000-hoist-polyglot-monorepo-architecture-convention--values-to-personal-global-scope.md) — may belong under `private.bukzor-llc`

- [ ] Rule on adding a standing lesson to `CLAUDE.md`: mistaking two cases of
      an unconditional for two special cases of a conditional, and the
      corollary that even genuine special cases are often worth re-defining
      into one unconditional case. Raised 2026-10-01 after it recurred three
      times in one session (empty `replace.md` read as a stipulation rather
      than deletion-by-definition; `shapes` as "markers or else key"; a write
      region defined as "search, else match, else body" where the operator's
      factoring was "the region is search; search defaults to match"). The
      authority is yours, so it would enter as `[!@bukzor]` -- the agent's
      offer, awaiting your word on whether it earns standing text.

- [ ] If nvim's tsc results go stale again (they keep the first results and
      stop updating, even while typing): don't close that nvim. Run
      `:LspDebug` there, type an error, leave insert mode, then have
      `~/.local/state/nvim/lsp.log` read for that moment. Last seen
      2026-11-20 in my-own-shadertoy; five `:LspRestart`s in one nvim didn't
      clear it but a new nvim did, so the stale state lives in nvim, not tsc.
- [ ] `claude-usage-rate`: sample on a schedule (~10 min, about one 0.1%
      step at current pace) so `--since` baselines land near any moment.
      Bounded by the usage API's 429 rate limit; readings are already
      written at full fidelity, only their density can improve.
- [ ] Declare the `\WSL Alpine boot` logon task (`wsl.exe -d Alpine --exec /bin/true`, limited token) in dotfiles: it boots the VM whose runit services run, exists on no record, and was `HighestAvailable`, making every service ambiently admin (`~/claude/pc-forensics/environment.kb/privilege-model.md`)
