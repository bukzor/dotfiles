---
label: MISE_OWNS
standing: user
todo: true
why:
  - ../goals.kb/any-version.md
  - ../requirements.kb/libc.md
authority:
  address: "~/.claude/todo.kb/2026-11-29-000-port-node-from-volta-to-mise.md"
  words: "let's commit the plan then get to work porting off volta onto mise"
  about: mise as the node manager, separate from pnpm, installed by brew
---

# mise, installed by Homebrew, owns the nodes

`brew install mise` puts mise on every host, as Homebrew puts uv and rustup:
the chain brew → mise → node mirrors brew → uv → python. mise manages node
and nothing else here (GLOBAL_ONLY); uv owns python.

On musl, mise fetches `linux-x64-musl` builds from
unofficial-builds.nodejs.org, which covers every major from v8.16.0 to the
newest, about a day behind nodejs.org. Homebrew's mise is a glibc build
running on Homebrew's own `ld.so`, yet it detects the host's musl and fetches
musl nodes (verified 2026-11-29, mise 2026.11.14 and 2026.11.15).
unofficial-builds publishes no signature, so mise checks only the SHASUMS
from that same host, and says so on stderr.
