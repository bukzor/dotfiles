---
label: NODE_COMPILE
standing: agent
todo: true
why:
  - ../requirements.kb/libc.md
  - ../architecture.kb/mise-owns.md
---

# `node.compile = false` makes mise fetch a prebuilt node on Alpine

On Alpine, mise defaults `all_compile` to true, and so builds node from
source, until mise 2027.8.0. `node.compile = false` turns that off for node
alone, and wins over `all_compile = true` (verified 2026-11-29, mise
2026.11.15 on buck-win10):

- with neither set: "we will fetch the source and compile",
  `node-v20.19.0.tar.gz` from nodejs.org;
- with `node.compile = false`, or `all_compile = false`:
  `node-v20.19.0-linux-x64-musl.tar.gz` from unofficial-builds, whose
  `bin/node` uses `/lib/ld-musl-x86_64.so.1`;
- with both `all_compile = true` and `node.compile = false`: the musl
  tarball.

`all_compile = false` also works, but reaches every tool mise might
install, and here mise installs only node.

On glibc hosts, mise's default is already prebuilt (the automatic
`all_compile = true` is Alpine's and NixOS's alone, per mise's deprecation
warning), so the setting changes nothing there. Not yet observed on a glibc
host.
