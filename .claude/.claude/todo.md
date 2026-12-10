---
managed-by: Skill(llm-subtask)
---

Scope: Claude configuration (`~/.claude` itself).

- [ ] Make session naming fire consistently: `hooks/session-rename.py`
      (UserPromptSubmit) adds a one-line reminder while the session is
      unnamed, from about the 2nd prompt on. The trigger
      `when/the-session-focus-becomes-clear--naming-the-session.md` works
      where it fires but has no event to hang on (owner, 2026-12-10: "i wish
      it was a bit more consistent").
- [ ] Skill-bank IMPERATIVE `Bash("ls -RF skill.kb/must-read.kb/")` is
      cwd-relative, so every skill load composes a `(cd … && ls)` and trips
      `before/composing-a-Bash-command.md`. Give the canonical text (in
      `skills/llm-must-read-kb/SKILL.md`, "Skill scope") a command that runs
      as written from any cwd, e.g. `llm-must-read-ls` on the skill's base
      dir. Canonical text: owner's call. Related, unanswered: should a blind
      run skip the startup `must-read://~` listing, given "look at no other
      file"?
- [ ] [todo.kb/2026-07-07-000-lazy-load-system-for-capabilities-disabled-in-context-slimming-pass.md](todo.kb/2026-07-07-000-lazy-load-system-for-capabilities-disabled-in-context-slimming-pass.md)
- [ ] Adjudicate 14 sessions.kb entries the schema rejects, uncovered by
      the `penguin/` -> `penguin.kb/` rename (2026-08-10). The collection
      had been invisible to `llm.kb-validate` since the per-host layout
      landed, so a month of drift accumulated unseen. Three groups, and
      in most of them **the corpus looks right and the schema looks
      wrong**:
  - [ ] `cost-benefit-sweh` on 8 entries. Eight independent sessions
        added SWEh ratings to session entries; the schema never learned
        the field and `additionalProperties: false` rejects them. Almost
        certainly bless it — `$ref` llm-subtask's `$defs/sweh-value` so
        `wsjf-rank` can read sessions the same way it reads todos.
  - [ ] Relationship fields, organically grown, three spellings for
        arguably two ideas: `parent` (2), `prior-sessions` (2),
        `spawned` (1). Pick a vocabulary, migrate, then schematize.
  - [ ] Two `session.started` values are bare dates, not instants, and
        one entry (`move-skill-triggers-to-must-read-kb.md`) has no
        `session` block at all. Decide whether `started` should accept
        `date` for entries that only ever knew the day.
- [ ] Rule on `disable-model-invocation: true` for `commands/session-end.md`
      and `commands/commit.md`. Both are model-invocable today, so an agent
      can decide on its own to commit and push; the skills doc names exactly
      this case ("workflows with side effects ... like `/commit`, `/deploy`").
      Raised 2026-08-21 while diagnosing why `/session-end` drew "no such
      skill" pushback.
- [~] "No inline code in docs" as default policy — code goes in
      `{prefix}.py`, or `{prefix}.d/` past a file or two. It was folk
      knowledge re-derived per kb; `llm-claims-kb`'s maintenance guide
      argued it well ("a `verify:` is a command, never a program") but only
      for itself. Raised 2026-08-10 by three bukzor-packaging claim files
      whose `verify:` blocks each held a 15-line python one-liner; they
      collapsed into one `seams.py` with flags.
  - [x] `must-read.kb/before/editing-documentation.md` — stated as default
        policy, with the reason and the boundary (fragments and transcripts
        stay welcome, implementations don't)
  - [x] `before/writing-python-code.md` — one sentence, pointing at the above
  - [ ] the claims-kb skill's `verify:` guidance — left for whoever owns the
        `llm-claim-ledger` → `llm-claims` rename, so an outside edit doesn't
        collide with it
- [x] [todo.kb/2026-06-03-000-migrate-topic-reference-docs-from-must-readkb-to-referencekb.md](todo.kb/2026-06-03-000-migrate-topic-reference-docs-from-must-readkb-to-referencekb.md)

## Later

We haven't (yet) decided where to place these in the task queue.
Please read and consider slotting them.

Postbox implementation moved to its own sub-project (owner ruling
2026-08-29): `~/repo/github.com/bukzor/prototype.llm-postbox/` — work
queue in its `.claude/todo.md`, design kb moved there from
`docs/dev/postbox.design.kb/`.
- [ ] autoCompactWindow discrepancy: `settings.json` says 500000
      (set 2026-08-28) but 194 historical auto-compactions fired at mean
      ~172k — including never-fable sessions, so not model-linked. Watch
      the next auto-compactions; if still ~170k, file upstream. Evidence:
      `~/claude/how-to-claude-code/findings/2026-08-28-usage-review.md`.
- [ ] Effort experiment: default `high` for one week, xhigh reserved for
      the effort-tier agents. Motivation: xhigh everywhere = 87% of spend,
      thinking:text 93:7. Quality tradeoff is unmeasured — judge by feel,
      revert freely. Same findings doc.
- [ ] Bash SIGPIPE enforcement + hook silence: 167 head-under-pipefail
      failures in 21 days despite `bash-conventions.md`; hooks emitted
      3.5 Mtok of success noise. Candidates: PreToolUse hook rejecting
      `| head` patterns; audit hooks to be silent on success.
- [ ] Default model is fable-5 (a `/model opus[1m]` revert attempt printed
      "Kept model as Fable 5"). Routing analysis (findings doc,
      "Amendments") says: default opus, fable by deliberate switch or in
      lean workers.
- [ ] `~/router-debug` moved to `~/claude/router-debug` (reunify fold unit 004): rename
      `~/.claude/projects/-home-bukzor-router-debug/` to `-home-bukzor-claude-router-debug`
      so its transcripts follow? User's call (2026-11-10).
