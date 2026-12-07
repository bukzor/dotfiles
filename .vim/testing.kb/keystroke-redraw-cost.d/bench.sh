#!/bin/bash
# usage: [TMUX_BIN=tmux] [FILE=...] [N=150] [GAP=0.05] [COLS=209] [ROWS=46] \
#          bench.sh LABEL 'KEY...' [nvim args...]
# Sends N keystrokes, GAP seconds apart, to nvim in a tmux pane, cycling
# through KEY... (tmux key names), and reports per keystroke the bytes tmux
# sent to an attached terminal -- what the outer terminal must parse and
# render -- and nvim's CPU. A cycle that undoes itself (`l h`, `C-e C-y`)
# never reaches a buffer edge, so the work per key stays constant.
#
# Runs on a private tmux server (reading the usual ~/.tmux.conf) with a
# client attached through script(1): a session with no client renders
# nothing, so only an attached client shows tmux's own redraw cost. nvim
# edits a scratch copy of FILE, so typing gets the filetype's real plugins.
set -euo pipefail
label=$1 keys=$2; shift 2
src=${FILE:-$HOME/.vim/lua/bukzor/lsp.lua}
N=${N:-150} gap=${GAP:-0.05} cols=${COLS:-209} rows=${ROWS:-46}
T="${TMUX_BIN:-tmux} -L keystroke-$$"
outdir=$HOME/trash/keystroke-redraw-cost/$label
mkdir -p "$outdir"
file=$outdir/$(basename "$src")
cp "$src" "$file"
out=$outdir/client.out
: > "$out"

$T new-session -d -s s -x "$cols" -y "$rows" nvim -n "$@" "$file"
script -q -c "stty cols $cols rows $((rows + 1)); TERM=xterm-256color $T attach -t s" "$out" </dev/null >/dev/null &
sleep 5

pids() { local p=$1; echo "$p"; { pgrep -P "$p" || : "leaf: no children"; } | while read -r c; do pids "$c"; done; }
# utime+stime of nvim processes only: language servers are nvim's children
# too, and their indexing would swamp the redraw cost.
ticks() {
  pids "$($T display -p -t s '#{pane_pid}')" | xargs -I{} cat /proc/{}/stat | python3 -c '
import sys
total = 0
for line in sys.stdin:
    comm, rest = line.split(" (", 1)[1].rsplit(") ", 1)
    if comm == "nvim":
        fields = rest.split()  # starts at stat field 3
        total += int(fields[11]) + int(fields[12])
print(total)'
}

read -ra cycle <<< "$keys"
t0=$(ticks); b0=$(stat -c %s "$out")
for ((i = 0; i < N; i++)); do
  $T send-keys -t s "${cycle[i % ${#cycle[@]}]}"
  sleep "$gap"
done
sleep 1
t1=$(ticks); b1=$(stat -c %s "$out")
$T kill-server
wait || : 'script exits nonzero when its tmux server is killed'

python3 -c '
import os, sys
label, keys, n, t0, t1, b0, b1 = sys.argv[1:]
n = int(n)
cpu_ms = (int(t1) - int(t0)) * 1000 / os.sysconf("SC_CLK_TCK")
print(f"{label:>8} {keys:<10} {(int(b1) - int(b0)) / n:7.0f} bytes/key {cpu_ms / n:5.1f} ms CPU/key")
' "$label" "$keys" "$N" "$t0" "$t1" "$b0" "$b1"
