#!/bin/bash
# The Ruby that ~/bin/brew runs homebrew under: build it
# (homebrew-ruby-build.sh) unless the version pinned there already runs.
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

BUILD="$(cd -P "$(dirname "$0")" && pwd)/homebrew-ruby-build.sh"
RUBY="$HOME/prefix/homebrew-ruby/bin/ruby"

if (( DEBUG > 0 )); then
  set -x
fi

want="$(sed -n 's/^RUBY_VERSION=//p' "$BUILD")"
if [[ -x "$RUBY" ]] && have="$("$RUBY" -e 'print RUBY_VERSION')" && [[ "$have" == "$want" ]]; then
  exit 0
fi
exec "$BUILD"
