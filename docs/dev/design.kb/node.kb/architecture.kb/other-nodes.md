---
label: OTHER_NODES
standing: agent
todo: true
why:
  - ../goals.kb/one-owner.md
---

# Other nodes on a host never answer a bare name

- **A shim never falls through.** By default a shim that resolves no
  version execs the next `node` on PATH (verified 2026-11-29: with no
  version configured, the shim ran apk's 24.14.1). With
  `not_found_system_fallback = false` it exits with an error instead.
- **The shims precede every system directory on PATH**, so a distro's or
  Homebrew's `node`, `npm` or `npx` is shadowed even where it is installed.
- **Homebrew's node, where a formula depends on it, stays unlinked**
  (`brew unlink node`). Its dependents reach it through `opt/`, as with
  python's UV_OWNS. buck-win10 has none today.
- **A distro node the dotfiles installed for themselves is removed.**
  On buck-win10 that is apk's `nodejs` and `npm`, both in
  `/etc/apk/world`; nothing else there requires them.
