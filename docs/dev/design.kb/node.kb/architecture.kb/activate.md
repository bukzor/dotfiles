---
label: ACTIVATE
standing: agent
verdict: rejected
why:
  - ../requirements.kb/every-shell.md
---

# ~~`mise activate` puts the default node on PATH~~

`mise activate` rewrites PATH from a prompt hook, so cron's and anacron's
plain `sh` would never see it. That is the direnv failure EVERY_SHELL
describes. SHIMS serves both kinds of shell from one PATH entry.
