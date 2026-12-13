#!/bin/sh
# Builds <name>.checked by running <name>_check.sh once under sh:
# run-once repo/tool checks, no shell fan-out (that's default.tested.do).
# [!DRAFT] 2026-12-13, agent-authored, vetoable: each check declares what
# else it reads -- redo-ifchange on its files or an X.stamp of its trees
# (default.stamp.do), or redo-always when its subject is machine state
# (installed tools, job history, branch tips). The vendored
# minimal do stubs redo-always and never rebuilds; CI's fresh checkout is
# what makes it run everything.
set -eu
name=$2

redo-ifchange lib/sh/assert.sh "${name}_check.sh"

sh "${name}_check.sh" >&2

# stdout is the target: a gitignored pass certificate
date -Iseconds # not -Ins: BSD/macOS date has no ns timespec
