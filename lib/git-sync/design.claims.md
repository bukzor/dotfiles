# git-sync -- design ledger

Notation: `Skill(llm-claims)`. `!` the user ruled, `+` agent-signed
(veto invited), `?` open, bare follows from its premises or is certified.
`certified(TEST: case)` names a case in `git-sync_test.sh`; `mutant(...)`
names a broken variant that test was observed to reject. Single-file until
it survives a session boundary; then promote per `Skill(llm-design-kb)`.
Opened 2026-12-21.

## Mission

* SYNC! : publish the local branch's commits upstream while the worktree is
  dirty, and leave the uncommitted state as it was. -- authority: 2026-12-21,
  the user's recurring `add . / commit -am wip / pull --rebase / reset HEAD^ /
  push` sequence in `~`
* AGENTS! : agents run it too, finding it through standing conventions rather
  than per-session instruction. -- authority: 2026-12-21, "encode into a custom
  sub-command that agents know about"

## Goals

* ONE_COMMAND! <- SYNC AGENTS SHORTEST_PATH+ : one command, `git sync`,
  replaces the sequence, and carries the guards the hand-typed sequence lacks.
  -- authority: 2026-12-21, "love it. please do."
  * SHORTEST_PATH+ : an agent takes the shortest path it knows; a compliant
    path is adopted when it is the shortest. --
    `~/.claude/design-rules.kb/the-compliant-path-is-shortest.md`
* NO_STASH+ : uncommitted state is carried in commits, never in `git stash`.
  -- `~/.claude/reference.kb/git/conventions.md` "Setting work aside"
  * // unmarked house text, so signed `+` rather than `!`

## Requirements

* NO_LOSS <- SYNC : no real commit is ever reset away, on any path: a clean
  tree, a conflict, upstream already holding the local changes.
  -- certified(TEST: clean, redundant, conflict)
* RESTORE_EXACT+ <- SYNC INDEX_HYGIENE+ : after a sync, the staged diff, the
  unstaged diff, and the untracked set each equal what they were, less any
  part upstream already holds. -- certified(TEST: dirty, redundant)
  * INDEX_HYGIENE+ : the index may hold staged changes from other work, so
    flattening it is destructive. -- `conventions.md` "Index Hygiene"
* NEVER_PUBLISHED! : the commits that carry uncommitted state never reach a
  remote. -- authority: 2026-12-21, "prevented from pushing"
* SELF_EXPLAINING! : an agent meeting such a commit cold learns from the
  commit itself what it is and what to do. -- authority: 2026-12-21, "obvious
  to agents they shouldn't be there"
* RESUMABLE! <- NO_LOSS : an interrupted sync is finished by finishing the
  rebase and re-running `git sync`, with nothing else to remember.
  -- authority: 2026-12-21, approved sketch; certified(TEST: conflict)

## Architecture

* CARRIERS! <- NO_STASH RESTORE_EXACT : uncommitted state crosses the rebase
  as two commits on the branch: the index as it stands, then everything else
  (`add -A :/`). Restore is a mixed reset past the second, then a soft reset
  past the first, which reproduces the staged/unstaged split and returns
  formerly-untracked files to untracked. -- authority: 2026-12-21, approved
  sketch; certified(TEST: dirty)
  * ~~AUTOSTASH~~ : `rebase.autoStash=true`, zero code. -- verdict: declined,
    violates NO_STASH
  * ~~ONE_WIP~~ : the hand-typed single wip commit. -- verdict: declined,
    violates RESTORE_EXACT; mutant(hand-typed) fails "staging kept"
* ALWAYS_TWO! <- NO_LOSS REBASE_KEEPS_STARTED_EMPTY : both carriers are made
  `--allow-empty` every time, so creation never branches on tree state. The
  hand-typed sequence on a clean tree fails `commit`; chained with `;`, its
  `reset HEAD^` then eats a real commit. -- authority: 2026-12-21, approved
  sketch
* RESTORE_BY_TRAILER <- NO_LOSS RESUMABLE REBASE_DROPS_REDUNDANT : each reset
  runs only when HEAD carries the matching `Uncommitted:` trailer. A carrier
  that rebase dropped as redundant has its changes already in upstream, so
  skipping its reset is the correct restore. The same test makes a re-run after
  a conflict finish the job. -- certified(TEST: redundant;
  mutant(fixed-resets) resets the local commit away)
  * ~~EMPTY_KEEP~~ : rebase with `--empty=keep` so carriers survive and a fixed
    two resets stay safe. -- verdict: retracted 2026-12-21, superseded by
    RESTORE_BY_TRAILER. Keeping every carrier also needs
    `--reapply-cherry-picks`, which keeps the user's real commits that upstream
    already holds and pushes them as empty commits.
  * // the approved turn-1 sketch said `--empty=keep`; this replaces it
* FETCH_FIRST <- NO_LOSS RESTORE_BY_TRAILER : `git fetch` runs before the
  carriers exist, and the rebase is plain `git rebase` onto the configured
  upstream with git's default dedup; a network failure therefore leaves the
  tree untouched. -- certified(TEST: offline; mutant(fetch-late))
  * ~~PLAIN_PULL~~ : `git pull --rebase`, the step the user already types.
    -- verdict: retracted 2026-12-21, a failed fetch would strand the changes
    in carriers
* MARKER! <- SELF_EXPLAINING : subjects `UNCOMMITTED: staged changes` and
  `UNCOMMITTED: unstaged changes`; a body saying what it is and that `git sync`
  restores it; trailer `Uncommitted: staged` or `Uncommitted: unstaged`.
  -- authority: 2026-12-21, "love it. please do."
  * ~~WIP~~ -- verdict: declined by the user: `wip` means real work saved, its
    factoring deferred
  * ~~PARK~~ -- verdict: declined, `conventions.md` already uses "park" for the
    wip-branch move
* ONE_TEST+ <- ONE_RULE+ : the trailer is the only thing any code tests;
  subject and body are for readers.
  * ONE_RULE+ : `~/.claude/design-rules.kb/one-rule-one-implementation.md`
* PUSH_REFUSAL! <- NEVER_PUBLISHED CONFIG_HOOKS_ADDITIVE : a global config
  hook (`hook.refuse-uncommitted`, event `pre-push`) refuses a push when any
  commit new to that remote carries the trailer. Its message is the recovery
  instruction. -- authority: 2026-12-21, "love it. please do.";
  certified(TEST: refuse, ordinary)
  * ~~HOOKSPATH~~ : `core.hooksPath`. -- verdict: declined, it replaces every
    repo's own `.git/hooks`
* OLD_GIT? : on a host whose git predates `hook.<name>.*` config, the hook
  block is ignored and PUSH_REFUSAL silently doesn't run; built and tested
  only on buck-win10's git 2.56.1. Settles whether `git sync` should check
  `git hook list pre-push` before making carriers.
* NO_VERIFY_GAP! : `git push --no-verify` bypasses the refusal; accepted as
  deliberate. -- authority: 2026-12-21, "love it. please do."
* RESTORE_BEFORE_PUSH+ <- RESUMABLE : restore precedes push, so a failed push
  (remote moved since the fetch) leaves the worktree restored, and a re-run
  is an ordinary sync.
* NO_NESTING+ <- SELF_EXPLAINING : when HEAD already carries a carrier and the
  tree is dirty, `git sync` refuses and names the dirty tree. `git rebase`
  would refuse anyway, but its failure reads as a conflict to resolve.
  -- certified(TEST: nesting; mutant(no-nesting-check) fails only the message)
* AGENT_ADD_ALL! <- NEVER_PUBLISHED RESTORE_BY_TRAILER : agents run
  `git sync` freely, though auto mode denies them `git add .` and
  `git add -A` and `git sync` runs `add -A :/` inside. The harm that deny
  guards -- unrelated files swept into published commits -- cannot occur
  here. -- authority: 2026-12-21, "agreed."

## Concurrency

* CONCURRENCY+ : git locks each command (`index.lock`, per-ref locks), never
  a sequence, so between `git sync`'s steps another process can move HEAD or
  the index. Paths found by reading the script, 2026-12-21:
  * a reset decided on a stale HEAD: two syncs both see a carrier, one peels
    it, and the other's `reset --soft HEAD^` drops a real commit from the
    branch (reflog-recoverable). The one NO_LOSS breach found.
  * a commit landing on the carriers buries them: restore skips, the push is
    refused, and a re-run stacks new carriers above the real commit.
  * staging made mid-sync by another process is reset away; its content
    survives in the worktree.
  * worktree edits mid-rebase: git's overwrite checks should stop the rebase
    rather than clobber them (untested).
* INDEX_LOCK! (todo) <- CONCURRENCY NO_LOSS LOCK_FACTS : `git sync` holds
  `index.lock` from after the fetch until before the push, working through
  that span on its own index via `GIT_INDEX_FILE`. Every index-writing git
  command elsewhere -- `add`, `commit`, `commit-staged`, `commit-files`,
  `rebase` -- fails fast meanwhile. Closes the first three paths.
  -- authority: 2026-12-21, "yes"
  * WORKING_INDEX_IS_THE_LOCK+ (todo) : the private index is `index.lock`
    itself: copy `index` into it, point `GIT_INDEX_FILE` at it, install by
    renaming it over `index` -- git's own lockfile protocol. Install runs on
    every exit after acquisition, errors included, so a conflict stop hands
    back the lock and the conflicted index. A hard kill leaves `index.lock`
    holding the true index: `mv .git/index.lock .git/index` recovers it, and
    deleting it (git's stock advice) loses only staging, since the content
    is in the carriers.
    * // supersedes the chat proposal of a separate private index plus
      leftover-detection: one file, no leftover state
  * ~~SYNC_FLOCK~~ : `flock` around the run. -- verdict: superseded by
    INDEX_LOCK, which also excludes git processes other than `git sync`
  * ~~CAS_RESET~~ : guard each reset with `update-ref <new> <old>`.
    -- verdict: superseded; under the lock only ref-only plumbing moves HEAD
* BURIED+ (todo) <- CONCURRENCY SELF_EXPLAINING : `git sync` refuses when a
  carrier sits in `@{u}..HEAD` below a real commit, naming the commits.
* LOCK_FACTS : with `index.lock` held, `git add`, `git commit`, and
  `git commit-staged` fail at once; `git status` succeeds; `git update-ref`
  and any command on another `GIT_INDEX_FILE` succeed; a rebase that
  conflicts, is resolved, and continues runs entirely on an alternate index
  under the held lock. -- certified(scratch experiment 2026-12-21, git
  2.56.1; the port's tests re-certify it)
* NO_WAIT+ : git fails rather than waits on `index.lock`, so a blocked agent
  sees git's stock error and retries. -- agent's reading of git-config(1),
  which offers timeouts for refs and packed-refs only; unverified

## Components

* PORT! (todo) <- ONE_RULE+ INDEX_LOCK : `git sync` moves into
  `~/repo/github.com/bukzor/git-partial.prototyping` as a Rust program, a
  third `[[bin]]` of the `git-commit-staged` crate, reusing its `IndexLock`
  (`lock.rs`), which already serves `commit-staged` the same way. This
  ledger moves with it; `~/lib/git-sync/` and the `~/bin/git-sync` symlink go
  once the binary installs under the same name. LAYOUT and ONE_FILE describe
  the bash prototype until then. -- authority: 2026-12-21, "yes"; task: that
  repo's `.claude/todo.d/2026-12-21-000-port-git-sync.md`

* LAYOUT+ : `~/lib/git-sync/` holds `git-sync` (bash), its test
  `git-sync_test.sh`, and this ledger; `~/bin/git-sync` symlinks the script.
  Mirrors `~/lib/wsl-only/crash-recorder/`.
* ONE_FILE+ <- ONE_TEST : the push refusal is `git-sync pre-push`, a
  subcommand of the same script, so the trailer test has one implementation.

## Deliverables

* CONVENTIONS_LINE <- AGENTS : `~/.claude/reference.kb/git/conventions.md`
  names `git sync` under Push; agents read that file before every git command.
* HOOK_CONFIG <- PUSH_REFUSAL : `~/.gitconfig` carries the hook.
* TEST : `git-sync_test.sh` runs each case in a throwaway HOME with a bare
  remote and two clones, so no user config or hook leaks in.

## Background: git 2.56.1 behavior

* REBASE_KEEPS_STARTED_EMPTY : rebase keeps commits that start empty.
  -- authority: git-rebase(1) `--keep-empty`; certified(TEST: clean)
* REBASE_DROPS_REDUNDANT : rebase drops a commit that becomes empty
  (`--empty=drop` is the default) and skips one whose patch upstream already
  holds (unless `--reapply-cherry-picks`). -- authority: git-rebase(1);
  certified(TEST: redundant)
* CONFIG_HOOKS_ADDITIVE : hooks configured as `hook.<name>.*` run in config
  order, and the hookdir's hook runs last, so a global config hook adds to a
  repo's own hooks. -- authority: git-hook(1) `run`
