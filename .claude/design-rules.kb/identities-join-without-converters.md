---
label: IDENTITIES_JOINED
standing: agent
force: should
why:
- name-things-before-starting-them.md
- ../docs/dev/claims.kb/design/owner-parity.md
---

# Every name for a thing reaches every other

When the system mints every name for one thing, use one string for all of
them. Otherwise store the thing once under its minted id and make each
alias a symlink to it. A conversion command is the last resort, for names
outside the filesystem. `find -L . -samefile X` then lists every alias.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
