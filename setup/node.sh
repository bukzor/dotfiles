#!/bin/sh
# Takes a host to the default node, pnpm, and corepack, per
# ~/docs/dev/design.kb/node.kb/components.kb/setup-node.md
# Run from a login shell: npx must resolve to mise's shims, and pnpm refuses a
# global install unless ~/prefix/pnpm/bin is already on PATH.
set -eux
brew install mise
mise install
cd ~
# A one-shot corepack runs the pnpm that ~/package.json pins; that pnpm
# installs the permanent corepack, whose bins include `pnpm`.
npx --yes corepack@latest pnpm add -g corepack
pnpm-upgrade-g
node --version
pnpm --version
