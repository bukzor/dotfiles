#!/bin/bash
# Set up an Alpine host, once the distro exists (wsl.sh) and dotfiles are
# checked out. Safe to re-run.
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

HERE="$(cd -P "$(dirname "$0")" && pwd)"

if (( DEBUG > 0 )); then
  set -x
fi

"$HERE"/homebrew.sh
brew bundle --file "$HOME/Brewfile"
"$HERE"/runit.sh
"$HERE"/cron.sh
"$HERE"/monit.sh
