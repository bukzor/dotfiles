#!/bin/sh
# The bare names (`python`, `python3`, `pip`) behave as members of the home
# workspace. Each assertion is labeled with the claim it observes, from
# docs/dev/design.kb/python.kb/.
set -eu
here=$(dirname "$0")
repo=$(cd "$here/.." && pwd)
. "$repo/lib/sh/assert.sh"

if [ "$repo" != "$HOME" ]; then
  echo "skip: the bare names serve the checkout at ~, not $repo" >&2
  exit 0
fi

status_of() { # status_of CMD... -- print CMD's exit status
  status=0
  "$@" >/dev/null 2>&1 || status=$?
  echo "$status"
}

venv=$HOME/.venv
lock_before=$(cksum <"$HOME/uv.lock")
unset PYTHONPATH # membership must supply bukzor.*, not the environment

# A directory whose pin differs from the home workspace's interpreter.
tmp=$(mktemp -d)
trap 'rm -r "$tmp"' EXIT
cd "$tmp"
tmp=$(pwd -P)
echo 3.12 >.python-version

for name in python python3; do
  assert_eq "CWD_INDEPENDENT: $name ignores the caller's .python-version" \
    "$venv" "$("$name" -c 'import sys; print(sys.prefix)')"
done

assert_eq "TRANSPARENT: working directory" \
  "$tmp" "$(python -c 'import os; print(os.getcwd())')"
assert_eq "TRANSPARENT: argv" \
  "['a b', '', '*']" "$(python -c 'import sys; print(sys.argv[1:])' 'a b' '' '*')"
assert_eq "TRANSPARENT: stdin is the program" \
  42 "$(echo 'print(6 * 7)' | python)"
assert_eq "TRANSPARENT: exit status" \
  7 "$(status_of python -c 'raise SystemExit(7)')"

assert_eq "HOME_MEMBER: ~/lib/pythonpath and the declared packages import" \
  0 "$(status_of python -c 'import bukzor, pynvim, yaml')"
assert_eq "PIP_SHIM: pip reports from python's environment" \
  "$(python -c 'import sysconfig; print(sysconfig.get_path("purelib"))')" \
  "$(pip show pynvim | sed -n 's/^Location: //p')"

VIRTUAL_ENV=$venv uv pip uninstall --quiet pudb
assert_eq "SELF_HEAL: the next call restores a removed package" \
  0 "$(status_of python -c 'import pudb')"
assert_eq "SELF_HEAL: no call rewrites ~/uv.lock" \
  "$lock_before" "$(cksum <"$HOME/uv.lock")"

assert_done
