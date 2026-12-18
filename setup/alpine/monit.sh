#!/bin/bash
# Install monit. It runs as the runit service ~/.config/runit/<hostname>/monit,
# reading ~/.config/monit/<hostname>.monitrc.
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

if (( DEBUG > 0 )); then
  set -x
fi

sudo apk add monit
