#!/bin/sh
# Runs every executable in bin/tests/ (each named for the bin/ script it tests);
# run by `redo test` (default.checked.do), hence CI.
set -u
redo-ifchange "$(cd "$(dirname "$0")/.." && pwd)/bin.stamp" # bin/tests/* and the scripts they test
fails=0
for t in "$(dirname "$0")"/tests/*; do
  [ -x "$t" ] || continue
  echo "# $t"
  "$t" || { echo "not ok - $t exited $?"; fails=$((fails + 1)); }
done
[ "$fails" -eq 0 ]
