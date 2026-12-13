#!/bin/sh
# Builds X.stamp: a checksum of every non-ignored file under X, recomputed on
# every run but counted as changed only when a file is edited, added or
# removed. A target that reads a whole tree depends on its stamp; listing
# today's files instead would miss the next one added.
set -eu
redo-always
git ls-files --cached --others --exclude-standard -- "$2" |
  while IFS= read -r f; do
    if [ -f "$f" ]; then # skip deleted files and submodule directories
      printf '%s\n' "$f"
    fi
  done |
  tr '\n' '\0' | xargs -0 cksum >"$3"
redo-stamp <"$3"
