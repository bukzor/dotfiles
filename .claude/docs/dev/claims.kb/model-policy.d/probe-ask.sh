#!/bin/bash
# probe-ask.sh: needs tmux. Starts an interactive session with probe-ask-mod
# loaded, waits for its `$.ui.ask`, answers with the first option, and asserts
# the held request went out on haiku (ASK_IN_STEP).
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

wait_for() {  # wait_for SECONDS COMMAND...: until COMMAND succeeds
  local n=$1; shift
  for _ in $(seq 1 "$n"); do
    if "$@"; then return 0; fi
    sleep 1
  done
  return 1
}
pane_shows() { [[ $(tmux capture-pane -p -t "$target") == *"$1"* ]]; }
log_count_at_least() { (( $(find "$work/log" -name '*.json' | wc -l) >= $1 )); }

here=$(cd "$(dirname "$0")" && pwd)

if (( DEBUG > 0 )); then
  set -x
fi

work=$(mktemp -d "$HOME/trash/model-policy-probe-ask.XXXXXX")
mkdir "$work/log"
target=$(tmux-spawn -n probe-ask -c "$HOME" -- env BKZ_MODEL_PROBE_DIR="$work/log" \
  claude --plugin-dir "$here/probe-ask-mod" --model sonnet 'Reply with the single word ok.')
trap 'tmux kill-window -t "$target"' EXIT
wait_for 90 pane_shows 'is starved (probe)'
tmux send-keys -t "$target" Enter
wait_for 60 log_count_at_least 2
tmux send-keys -t "$target" '/exit' Enter
wait_for 20 pane_shows 'Resume this session' || : 'the window is killed regardless'

jq -s -e 'map(select(.event == "turn.step"))[0].answeredBy == "claude-haiku-5-5"' "$work"/log/*.json
echo "ok: $work"
