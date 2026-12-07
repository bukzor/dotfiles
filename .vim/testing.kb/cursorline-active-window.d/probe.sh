#!/bin/bash
# usage: probe.sh [FILE]
# Drives nvim in a private tmux server and records the cursorline plugin's
# window-local state at each step, by having nvim itself write
# `&cursorline`/`&cursorcolumn` to a file.
set -euo pipefail
file=${1:-$HOME/.vim/lua/bukzor/lsp.lua}
T="tmux -L cursorline-$$"
out=$HOME/trash/cursorline-active-window/states.txt
mkdir -p "$(dirname "$out")"
: > "$out"

record() {
  $T send-keys -t s ":call writefile(['$1 cul='.&cul.' cuc='.&cuc], '$out', 'a')" Enter
  sleep 0.3
}

$T new-session -d -s s -x 120 -y 40 nvim -R "$file"
sleep 3
record startup
$T send-keys -t s l; sleep 0.05
record just-moved
sleep 1
record idle-1s
$T send-keys -t s ':split' Enter; sleep 0.3
$T send-keys -t s C-w j; sleep 0.1
$T send-keys -t s C-w k; sleep 0.1
$T send-keys -t s ":call writefile(['inactive-window cul='.getwinvar(winnr('#'),'&cul').' cuc='.getwinvar(winnr('#'),'&cuc')], '$out', 'a')" Enter
sleep 0.3
$T kill-server
cat "$out"
