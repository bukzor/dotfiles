---
label: ONE_OWNER
standing: agent
why:
  - ../mission.md
  - rational.md
---

# The bare names have exactly one owner

Every other interpreter on a host (the distro's, Homebrew's dependency
kegs, uv's other versions) may exist, but none of them answers a bare name.
Which python a bare name reaches is then one fact to check, not a race
through PATH order.
