---
label: NODE_ONE_OWNER
standing: agent
why:
  - ../mission.md
  - rational.md
---

# The bare names have exactly one owner

Every other node on a host (the distro's, Homebrew's dependency kegs, a
project's own download, mise's other versions) may exist, but none of them
answers a bare name. Which node a bare name reaches is then one fact to
check, not a race through PATH order.
