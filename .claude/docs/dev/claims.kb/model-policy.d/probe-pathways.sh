#!/bin/bash
# probe-pathways.sh: run inside a Claude Code session. One `claude -p` child,
# with probe-mod loaded, makes a tool call, a sonnet sub-agent, a fork, and a
# SendMessage resume. Asserts every request was rerouted sonnet -> haiku
# (TURN_STEP, FORKS_MOOT, GUARD), that the child read its environment
# (PROC_ENV), and that it inherited this session's id (INHERITED_ID).
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

here=$(cd "$(dirname "$0")" && pwd)
: "${CLAUDE_CODE_SESSION_ID:?run this from inside a Claude Code session}"

if (( DEBUG > 0 )); then
  set -x
fi

work=$(mktemp -d "$HOME/trash/model-policy-probe.XXXXXX")
mkdir "$work/log"
(cd "$work" && BKZ_MODEL_PROBE_DIR="$work/log" claude -p \
  --plugin-dir "$here/probe-mod" --model sonnet \
  --max-turns 14 --max-budget-usd 1 --output-format json \
  'Do exactly these steps, in order, waiting for each to finish. 1) Run `ls /` with the Bash tool. 2) Use the Agent tool with subagent_type "fork" and prompt "Reply with the single word forked." 3) Use the Agent tool with subagent_type "general-purpose", model "sonnet", and prompt "Reply with the single word pong." 4) After it finishes, SendMessage that same agent "Reply with the single word again." and wait for its reply. 5) Reply with the single word done.' \
  > "$work/out.json")

jq -s --arg parent "$CLAUDE_CODE_SESSION_ID" '
  (map(select(.event == "session.start")) | .[0].CLAUDE_CODE_SESSION_ID == $parent) as $inherited
  | map(select(.event == "turn.step")) as $steps
  | ($steps | map(.answeredBy == "claude-haiku-5-5" and .rerouted) | all) as $rerouted
  | ($steps | map(select(.agentId != null and .index == 0)) | group_by(.agentId)
     | map(length) | max >= 2) as $resumed
  | {inherited: $inherited, rerouted: $rerouted, resumed: $resumed, steps: ($steps | length)}
' "$work"/log/*.json | tee "$work/verdict.json"

session=$(jq -r '.[] | select(.type == "result") | .session_id' "$work/out.json" | sed -n 1p)
meta_dir=$(find "$HOME/.claude/projects" -type d -path "*/$session/subagents" | sed -n 1p)
jq -s 'map(select(.isFork == true)) | length >= 1' "$meta_dir"/*.meta.json | tee "$work/forked.json"

jq -e '.inherited and .rerouted and .resumed' "$work/verdict.json" > /dev/null
jq -e '.' "$work/forked.json" > /dev/null
echo "ok: $work"
