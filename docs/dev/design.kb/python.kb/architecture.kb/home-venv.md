---
label: HOME_VENV
standing: agent
why:
  - ../goals.kb/home-member.md
  - ../requirements.kb/cwd-independent.md
  - ../requirements.kb/self-heal.md
---

# The bare names run inside the home workspace's environment

Every call resolves as the home workspace would: the interpreter `~`'s
configuration selects, inside `~/.venv`, synced from `~/uv.lock`. The
caller's directory plays no part in choosing it.
