#!/bin/bash
# Install cronie (crond, anacron, and a setuid crontab; busybox's crontab
# can't install a user table) and load the tracked crontab. crond itself is
# the runit service ~/.config/runit/<hostname>/crond. The jobs log through
# logrotate, which comes from ~/Brewfile.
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

sudo apk add cronie
crontab "$HOME/.config/cron/crontab"
