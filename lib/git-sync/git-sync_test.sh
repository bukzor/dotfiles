#!/bin/bash
# Each case builds a bare remote and two clones (a, b) in a throwaway HOME, so
# no user config or hook leaks in; b plays the other machine.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
# shellcheck source=../sh/assert.sh
. "$here/../sh/assert.sh"
sync="$here/git-sync"

root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT

fresh() { # fresh CASE -- cd into a new clone `a` with sibling clone `b`
  local dir="$root/$1"
  mkdir -p "$dir/home"
  export HOME="$dir/home" GIT_CONFIG_NOSYSTEM=1
  git config --global user.name test
  git config --global user.email test@example.com
  git config --global init.defaultBranch main
  git config --global hook.refuse-uncommitted.event pre-push
  git config --global hook.refuse-uncommitted.command "$sync pre-push"
  git init -q --bare "$dir/remote.git"
  git clone -q "$dir/remote.git" "$dir/b" 2>/dev/null
  printf 'base\n' >"$dir/b/f"
  printf 'base\n' >"$dir/b/s"
  git -C "$dir/b" add f s
  git -C "$dir/b" commit -qm base
  git -C "$dir/b" push -q origin main
  git clone -q "$dir/remote.git" "$dir/a"
  cd "$dir/a"
}

upstream() { # upstream FILE CONTENT -- b commits and pushes
  printf '%s\n' "$2" >"../b/$1"
  git -C ../b add "$1"
  git -C ../b commit -qm "upstream $1"
  git -C ../b push -q origin main
}

carriers() { git log --format='%(trailers:key=Uncommitted,valueonly)' origin/main..HEAD | tr -d '\n'; }
staged() { git diff --cached --name-only . | tr '\n' ' '; }
unstaged() { git diff --name-only . | tr '\n' ' '; }
untracked() { git ls-files --others --exclude-standard . | tr '\n' ' '; }

: 'case: dirty tree, upstream moved'
fresh dirty
printf 'local\n' >l; git add l; git commit -qm local
upstream x upstream
printf 'staged\n' >s; git add s
printf 'unstaged\n' >f
printf 'new\n' >n
"$sync" >/dev/null 2>&1 || :
assert_eq "dirty: remote has the local commit" "$(git rev-parse HEAD)" "$(git rev-parse origin/main)"
assert_eq "dirty: local commit rebased onto upstream" "upstream x" "$(git log -1 --format=%s HEAD^)"
assert_eq "dirty: staging kept" "s " "$(staged)"
assert_eq "dirty: unstaged kept" "f " "$(unstaged)"
assert_eq "dirty: untracked stays untracked" "n " "$(untracked)"
assert_eq "dirty: no carriers on the branch" "" "$(carriers)"
assert_eq "dirty: no carriers on the remote" "" "$(git log --format='%(trailers:key=Uncommitted,valueonly)' origin/main | tr -d '\n')"

: 'case: clean tree never resets a real commit away'
fresh clean
printf 'local\n' >l; git add l; git commit -qm local
upstream x upstream
"$sync" >/dev/null 2>&1 || :
assert_eq "clean: HEAD is the local commit" "local" "$(git log -1 --format=%s HEAD)"
assert_eq "clean: pushed" "$(git rev-parse HEAD)" "$(git rev-parse origin/main)"

: 'case: upstream already holds the staged change'
fresh redundant
printf 'local\n' >l; git add l; git commit -qm local
upstream s same
printf 'same\n' >s; git add s
printf 'unstaged\n' >f
"$sync" >/dev/null 2>&1 || :
assert_eq "redundant: HEAD is the local commit" "local" "$(git log -1 --format=%s HEAD)"
assert_eq "redundant: nothing left staged" "" "$(staged)"
assert_eq "redundant: unstaged kept" "f " "$(unstaged)"
assert_eq "redundant: no carriers" "" "$(carriers)"

: 'case: conflict, then resume'
fresh conflict
upstream f theirs
printf 'mine\n' >f
rc=0; "$sync" >/dev/null 2>&1 || rc=$?
assert_eq "conflict: sync stops nonzero" 1 "$((rc != 0))"
printf 'resolved\n' >f; git add f
GIT_EDITOR=true git rebase --continue >/dev/null 2>&1
"$sync" >/dev/null 2>&1 || :
assert_eq "conflict: resolution is unstaged" "f " "$(unstaged)"
assert_eq "conflict: resolution content" "resolved" "$(cat f)"
assert_eq "conflict: no carriers" "" "$(carriers)"
assert_eq "conflict: in sync with remote" "$(git rev-parse HEAD)" "$(git rev-parse origin/main)"

: 'case: a carrier refuses to push'
fresh refuse
printf 'mine\n' >f
git commit -qam 'UNCOMMITTED: unstaged changes' -m 'Uncommitted: unstaged'
before=$(git rev-parse origin/main)
rc=0; out=$(git push origin main 2>&1) || rc=$?
assert_eq "refuse: push fails" 1 "$((rc != 0))"
assert_eq "refuse: remote unchanged" "$before" "$(git -C ../remote.git rev-parse main)"
assert_eq "refuse: message names git sync" 1 "$(grep -c 'run `git sync`' <<<"$out" || :)"

: 'case: an ordinary push passes the hook'
fresh ordinary
printf 'local\n' >l; git add l; git commit -qm local
git push -q origin main 2>/dev/null
assert_eq "ordinary: pushed" "$(git rev-parse HEAD)" "$(git -C ../remote.git rev-parse main)"

: 'case: no nesting'
fresh nesting
printf 'mine\n' >f
git commit -qam 'UNCOMMITTED: unstaged changes' -m 'Uncommitted: unstaged'
head=$(git rev-parse HEAD)
printf 'more\n' >s
rc=0; out=$("$sync" 2>&1) || rc=$?
assert_eq "nesting: sync refuses" 1 "$((rc != 0))"
assert_eq "nesting: message names the dirty tree" 1 "$(grep -c 'tree is dirty' <<<"$out" || :)"
assert_eq "nesting: HEAD unchanged" "$head" "$(git rev-parse HEAD)"
assert_eq "nesting: tree untouched" "s " "$(unstaged)"

: 'case: an unreachable remote changes nothing'
fresh offline
printf 'mine\n' >f
head=$(git rev-parse HEAD)
git remote set-url origin "$root/offline/nowhere.git"
rc=0; "$sync" >/dev/null 2>&1 || rc=$?
assert_eq "offline: sync fails" 1 "$((rc != 0))"
assert_eq "offline: HEAD unchanged" "$head" "$(git rev-parse HEAD)"
assert_eq "offline: tree untouched" "f " "$(unstaged)"

assert_done
