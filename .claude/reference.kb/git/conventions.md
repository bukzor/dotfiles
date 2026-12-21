# Git conventions

### Repository Targeting

Use `git -C <directory>` to specify the repository -- never `cd <directory> && git`:

```bash
git -C /path/to/project status
git -C /path/to/project diff HEAD~1
```

### Path Scoping

**MANDATORY:** ALL git commands MUST include explicit path arguments.

Use `.` for current directory when operating on the whole repository:

```bash
git status -s .
git diff .
git l -n10 .
```

### Log

Use `git l` (alias) instead of `git log --oneline`. It provides graph, ISO date, and relative time:

```bash
git l -n5 .           # recent commits at path
git l -n10            # recent commits in repo
```

Other paths:

```bash
git status -s path/to/file
git diff path/to/directory/
```

### Push

Ordinary `push` is not caution-gated at `git-caution: solo|personal`: push
freely, don't ask. Only the force variants consult the caution table in
`commit.md`. Leaving verified work unpushed is the state that costs something.

> [!@bukzor] 2026-11-22: at `git-caution: personal`, keep the remote up to
> date -- push each commit once it is stable. While still iterating on it
> (amends, fixups, squashes ahead), a push is churn: every later rewrite
> costs a force-push.

> [!@bukzor] 2026-12-21: to push past a dirty tree, run `git coop push
> --rebase`. It rebases onto upstream, pushes, and leaves staged, unstaged,
> and untracked changes as they were. A commit titled `UNCOMMITTED:` is one of
> its carriers: never push, amend, or build on it -- re-run the command.
> Design:
> `~/repo/github.com/bukzor/git-partial.prototyping/docs/dev/sync.claims.md`.

For commits, see `~/.claude/reference.kb/git/commit.md` — always use `git coop commit`.

### Index Hygiene

The index may contain staged changes unrelated to current work. Treat index modification as destructive.

- Stage changes with `git add` before committing
- Use `git coop commit --staged` to commit only staged changes at specific paths
- Never use plain `git commit`, even with paths: `git coop commit PATHS` refuses
  to overwrite different content staged there

### Setting work aside

Never `git stash` — it's unscoped and destructive (silently moves the working
tree and index). To park in-progress work, commit it on a throwaway branch:

```bash
git checkout -b wip && git commit -am WIP && git checkout -
```

The work is a real commit (recoverable, inspectable), and `checkout -` returns
to the prior branch with a clean tree.
