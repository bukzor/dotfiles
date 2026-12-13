#!/bin/sh
# Builds <name>.<shell>.tested by running <name>_test.sh under <shell>,
# for any test co-located with its code (X_test.sh tests X).
# Shells: dash, ash (busybox), bash, zsh (in sh emulation).
set -eu
name=${2%.*}
shell=${2##*.}

# The test, lib/sh (its assert lib, and the code under test for lib/sh/*),
# and what the shell tests' hermetic HOME exposes: .profile, .bashrc, .config
# and bin. Trees go by stamp (default.stamp.do), so a file added to one
# reruns the test. .profile/.bashrc are absent on a pre-convergence checkout
# (e.g. main before task 000 lands); a test that doesn't source them
# shouldn't need them to exist.
deps="${name}_test.sh lib/sh.stamp .config.stamp bin.stamp"
for f in .profile .bashrc; do
  if [ -e "$f" ]; then
    deps="$deps $f"
  fi
done
# shellcheck disable=SC2086  # word-splitting the dep list is the point
redo-ifchange $deps

case $shell in
  ash) set -- busybox ash ;;
  zsh) set -- zsh --emulate sh ;;
  *) set -- "$shell" ;;
esac

TEST_SH="$*" "$@" "${name}_test.sh" >&2

# stdout is the target: a gitignored pass certificate
date -Iseconds # not -Ins: BSD/macOS date has no ns timespec
