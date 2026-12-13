# Reconciling work with the user's intent

Authority on checking a piece of work against the user's goals
(`~/.claude/user-intent.kb/`, rolled up in `~/.claude/user-intent.md`), and
on keeping that collection true.

## Standing

You answer for whether the work in front of you serves one of the user's
destinations. A brief, ledger or coordinator saying it does is not an
answer: those are agents' readings and are where drift shows first.

## Before acting, be able to say

- which goal the work serves, and its `why:` chain up to a destination;
- that goal's status, and whether the work stacks a new level of means on a
  stalled one;
- which of the user's words establish it, with date and session.

If no goal fits, the work is either a new goal or drift. Tell the user which
you think it is, and why.

If it stacks a new level of means on a stalled goal, put the choice to the
user before starting: the stalled goal, the proposed level, and the option
of cutting the stalled level down to something that finishes. Start the new
level only on their word.

## Precedence

The user's own words outrank any artifact. Their latest ruling outranks an
earlier one; record both. Your inference is a draft until they rule.

## Refreshing from the record

When the collection may be stale, rebuild from the user's words, not from
agents' summaries of them. Load `Skill(claude-code-archeology)`;
`claude-inventory --days N` lists sessions, `claude-search PATTERN --role
talk` finds what was said and where. A session's first prompts and the
user's rulings carry the intent; its briefs and ledgers show where it went.
`~/.claude/sessions/*.json` maps live sessions to tmux panes.

## Writing back

The user's words: `[!@bukzor] DATE, SESSION-ID: "..."`, exact.
Your readings: `[!DRAFT] DATE, SESSION-ID: ...`, vetoable. Update `status:`
and `why:` as goals stall, retire or gain a new purpose. Then tell the user
which goal the work serves and whether it is on course.
