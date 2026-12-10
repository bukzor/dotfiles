---
label: ALIAS_REMAP
standing: bare
verify: ANTHROPIC_DEFAULT_SONNET_MODEL=claude-haiku-5-5 claude -p --model sonnet 'Reply ok.' --output-format json | jq -c 'map(select(.type=="result"))[0].modelUsage|keys'  # ["claude-haiku-5-5"]
---

# `ANTHROPIC_DEFAULT_<FAMILY>_MODEL` redirects an alias

Set to a full model id, `ANTHROPIC_DEFAULT_SONNET_MODEL` (and its siblings for
`opus`, `haiku`, `fable`) makes the alias resolve to that id:
`claude -p --model sonnet` ran on `claude-haiku-5-5`. A bare alias as the
value is rejected (`unrecognized_model`). A full id elsewhere, such as the
settings `model`, is untouched; `ANTHROPIC_MODEL` outranks the settings
`model`, and `--model` outranks both.
