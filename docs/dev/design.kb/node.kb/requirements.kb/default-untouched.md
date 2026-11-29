---
label: DEFAULT_UNTOUCHED
standing: agent
why:
  - ../goals.kb/any-version.md
---

# Fetching or running another version leaves the default unchanged

Fetching a version, or running a command under it, changes no bare name.
`volta install` repinned the live default as a side effect on 2026-09-10,
taking corepack away until it was reverted.
