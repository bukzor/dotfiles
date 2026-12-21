---
triggers:
  - read: ~/.claude/reference.kb/git/conventions.md
---

# Git commit tooling

### Tools

Commit with **`git coop commit PATHS`**, never bare `git commit`:

- `git coop commit PATHS` commits the working tree's content at those paths
- `git coop commit --staged PATHS` commits what is staged there instead

`git commit-files` and `git commit-staged` are aliases for these two.

> Maintained at `~/repo/github.com/bukzor/git-partial.prototyping/`. Beta
> quality.

### Why

In a polyrepo with parallel agents, the index contains staged changes from other
work. Standard `git commit` would include those unrelated changes. This command
commits only specified paths, ignoring other staged state.

### General Case: git coop commit --staged

Commits whatever is staged at the specified paths:

```bash
git coop commit --staged paths... -- -m "message"
```

Works regardless of how changes got staged — by you, another agent, or prior
work. Commits exactly the staged state at those paths, nothing more.

**Rename pairs — pass both sides.** If a path is staged as half of a rename
(e.g. from a `git mv` or an editor rename), passing only the new path commits
an add without the matching delete — the old path's staged removal is left
behind, uncommitted, and HEAD ends up with both old and new versions of the
file. Always include the old path alongside the new one; `-n` (dry-run) then
shows a `D` line for the source. Its letters are only `M` and `D`, derived from
content presence — an added path prints `M`.

**Dry-run first:**

```bash
git coop commit --staged -n paths...
```

Arguments after `--` pass through to `git commit`:

- `--amend`, `--fixup`, `-C` (message reuse)
- GPG signing (`-S`)
- Commit hooks

### Common Case: git coop commit

When you want to commit your working tree edits (the typical "I edited files,
now commit them" workflow):

```bash
git coop commit paths... -- -m "message"
```

Commits new, modified, and deleted files. It refuses where different content is
staged at one of the paths, since that content would be lost.

**Dry-run:**

```bash
git coop commit -n paths...
```

### Inferring Commit Boundaries

Use mtime to understand the temporal structure of uncommitted changes:

```bash
git status -s <path> | awk '{print $2}' | xargs --replace find {} -type f -print0 | xargs -0 ls -lt --time-style=full-iso
```

This reveals work sessions and natural commit boundaries. Apply when:

- Changes span multiple days or sessions
- Multiple unrelated files appear in status
- Conversation context doesn't clearly indicate which changes to commit

Group into single-topic commits by:

1. **Time clustering**: Files modified within minutes likely belong together
2. **Logical grouping**: Files in the same feature/directory often form one
   commit
3. **Chronological order**: Commit oldest changes first to preserve history

### History Rewriting (Amend, Rebase, Force-Push)

Behavior depends on the repo's `git-caution` level.

1. Check CLAUDE.md frontmatter for `git-caution: solo|personal|shared`
2. If absent, infer:
   - Repo owned by `bukzor` (remote URL or filesystem path) → `personal`
     - Record `git-caution: personal` in CLAUDE.md frontmatter
   - Otherwise → `shared`

| Level      | Amend                | Force-push                              | Main branch                    |
| ---------- | -------------------- | --------------------------------------- | ------------------------------ |
| `solo`     | Freely               | Freely                                  | Is the working branch          |
| `personal` | Freely               | `--force-with-lease`                    | Prefer clean, user's call      |
| `shared`   | Own unpushed commits | Own branches only, `--force-with-lease` | Never without explicit request |

Reflog makes all local operations recoverable.

> [!@bukzor] 2026-11-29: "please cost that [a force-push] at zero,
> especially for commits we made just now". At `personal`, a pushed commit
> is as fixable as an unpushed one: repair it, `--force-with-lease`.

Ordinary (non-force) `push` is not a caution-gated action at `solo`/`personal`:
push freely, don't ask. Only the force variants consult the table.

**Amending your own commits from this session needs no verification.** Verify
authorship (`git log -1 --format='%an %ae'`) only when context is ambiguous
(session start, unfamiliar repo, shared branch).

Use `git coop commit --staged paths... -- --amend --no-edit` for the last commit,
`git coop commit --staged paths... -- --fixup SHA` for older commits.

> [!DRAFT] agent-authored 2026-09-03, vetoable — from an incident that day.
>
> **`--amend` is not path-scoped.** The paths constrain staging; the amend
> reuses HEAD's whole tree. If a parallel session moved HEAD since you last
> looked, amending absorbs its commit into yours and drops its message.
> Re-read HEAD immediately before every amend.

**No commit exists to repair another (unpushed, `solo`/`personal`):**
squash until each commit reads as written right the first time. If
message and content disagree, fix whichever is the bug.

### Commit Message Format

Single-quote the message — a prose body is full of backticks and `$`, which
double quotes substitute. `'"'"'` for a literal apostrophe. See
`../bash-conventions.md`.

```bash
bash <<'BASH'
git -C <directory> coop commit \
  path/to/file1 \
  path/to/dir/ \
  -- \
  -m 'Short summary usable as PR title

Describe the change in more detail, usable as PR description.
Focus on why over what.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>'
BASH
```

### Rewording a pushed commit

`git commit-tree` reuses the original's own tree and parent, so only the message
changes. Chain a second onto `$new` to reach the commit above it; force-push per
the caution table.

```bash
new=$(GIT_AUTHOR_DATE="$(git log --format=%aI -1)" \
      GIT_COMMITTER_DATE="$(git log --format=%cI -1)" \
      git commit-tree 'HEAD^{tree}' -p HEAD^ -m 'new message')
git update-ref refs/heads/main "$new" "$(git rev-parse HEAD)"   # old-value guard
git diff-tree <old-sha> HEAD                                    # no output = identical trees
```

### History surgery: verify with plumbing only

Porcelain `git diff` can report clean while trees differ: `diff.relative`
(set where the worktree root sits above cwd, e.g. the dotfiles repo rooted
at `~`) silently drops paths outside the cwd subtree. Verify with
`git diff-tree`, and prove a replayed commit with
`git diff-tree -p <a> <b> | git patch-id --stable` against the original.

Two path semantics coexist: pathspec arguments (`diff`, `reset`, `ls-tree`)
resolve cwd-relative, while `<rev>:<path>` and `update-index --cacheinfo`
are root-relative — the same string can address two different paths, turning
an edit into a silent no-op that porcelain then hides. Inspect parentage and
trees in a separate command before every ref mutation, and guard it
(`update-ref` with old-value). (Worked instance: 2026-08-29, three user
commits swallowed by a `reset --soft`+amend fixup; two repairs "verified
clean" by porcelain before plumbing exposed them.)

### Recovery: Accidental Index Inclusion

If a commit accidentally includes staged files from the dirty index:

```bash
git reset --soft HEAD^
git coop commit --staged <intended-paths...> -- -C ORIG_HEAD
```

This preserves the original commit message while scoping to the correct paths.
