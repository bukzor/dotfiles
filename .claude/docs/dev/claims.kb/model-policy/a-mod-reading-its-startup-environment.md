---
label: PROC_ENV
standing: bare
verify: model-policy.d/probe-pathways.sh
---

# A mod reads its process's environment with `$.env.get`

`$.env.get` returns the `claude` process's own environment, which is
the one it inherited at launch for the variables Claude Code sets only in its
children (`CLAUDE_CODE_SESSION_ID`, `CLAUDE_CODE_CHILD_SESSION`). The name must
be a string literal; `claude plugin validate` lists the names a mod reads.
