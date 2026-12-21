# Delegation

## Where it runs

> [!@bukzor] 2026-12-21, sensatim: adopted this routing. Agents forecast
> runtime, interaction and resumption badly, so the rule leans toward the
> user's eyes. Agent teams stay off.

- May it write anything -- files, commits, outward sends? Unsure counts as
  yes. Then a headful session:
  `tmux-spawn -n NAME -- claude -n NAME 'brief'`
  (`../before/spawning-a-tmux-window.md`).
- Read-only: in-process `Agent`, or headless `claude -p 'brief' </dev/null`.
- A quick message to an earlier session: `claude-msg ID 'text'`. It refuses
  while that session runs: a `-p` turn into a live session lands on a side
  branch, and the session's history loses it. Reach a live one with
  SendMessage.
- A wrong pick costs little: a headless session resumes headful with
  `claude --resume ID`.
- Agent teams would add a `name` parameter, but a named spawn then becomes a
  teammate whose result can be lost (anthropics/claude-code#71723, #88849,
  #105258).

## Spawn

- Pick the agent type whose description matches: difficulty tier × expected
  runtime (model+effort are pinned per leaf in `~/.claude/agents/`).
- In doubt between neighbors? Prefer the higher tier over the longer
  runtime -- unless the work truly runs >30 min.
- Spec every spawn: objective, output format, tools, boundaries.
- Give each agent its own directory and name it sole writer there. Never
  two agents on one file: the second write silently clobbers the first,
  and the loser is invisible until you diff. A resumed agent counts as a
  second writer -- one that reported "failed" can still finish and
  overwrite. You merge; they don't.
- Failed spawn: retry once in place with a repaired spec. Failed again?
  Incomplete run -- next runtime up (past `--ge-30min`: `effort-xhigh`, then
  `effort-max`, same model). Wrong approach -- next tier up.

## Writing the brief

- Brief the agent like a smart colleague who just walked in: the goal and
  why it matters, what you've already learned or ruled out, enough
  surrounding context for judgment calls. Terse command-style prompts
  produce shallow, generic work.
- Lookups: hand over the exact command. Investigations: hand over the
  question -- prescribed steps become dead weight when the premise is wrong.
- Never delegate understanding: "based on your findings, fix it" pushes
  synthesis onto the agent. Prove you understood -- file paths, line
  numbers, what specifically to change.
- Say when you need a short response ("report in under 200 words").
- Reusable instruction goes in a file the agent reads, not in the prompt.

  > [!DRAFT] agent-authored 2026-09-04, vetoable -- from a review whose
  > instructions half existed only in the dispatching session's chat.

  A prompt is unversioned, unreviewable, and gone with the session, so the
  next run of the same job silently gets a different brief. Put the standing
  part on disk and let the prompt name the workspace, the task, and what is
  particular to this run.
- Trust but verify: a report describes intent, not necessarily what
  happened. Check actual changes before reporting work done.

## Cache

- Retry on the same model in place.
- Switch models only by fresh spawn with a distilled brief -- never the
  transcript.
- Need parent context? Fork. Fresh-spawn a cheaper model instead only when
  the sub-task is about as large as the session so far (half that, if two
  tiers cheaper). No parent context? Plain spawn.

## Appendix -- basis (maintenance only)

Run cost ≈ model rate × effort rate. Cache rules derive from: a byte-identical
prompt prefix on the same model+effort is ~90% off while warm (ttl: 1 h).

```yaml
anthropic:
  token-cost:
    model:
      haiku: 0.5
      sonnet: 1.5 # after Sep 1
      opus: 2.5
      fable: 5
    effort: # estimated @90th percentile
      low: 0.8
      medium: 1
      high: 4
      xhigh: 12
      max: 20
sources:
  - https://platform.claude.com/docs/en/build-with-claude/effort
  - https://platform.claude.com/docs/en/about-claude/pricing
```
