---
label: AUTO
standing: agent
todo: true
why:
  - ./the-policy-cli.md
---

# Automatic mode follows each model's own meter

While a model is starved, its requests run one tier down: fable, opus, sonnet,
haiku. Starvation is read from what `claude-usage-rate` prints (its projection
at reset), cached for 10 minutes. When the reading fails, the last decision
stands, and a launch or request is never blocked on it.

Only a model's own meter counts (today only Fable has one); the overall weekly
meter does not drop every model.
