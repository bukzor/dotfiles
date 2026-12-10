---
label: NO_START_SETTER
standing: bare
verify: curl -sSL https://code.claude.com/docs/en/hooks.md | grep -nE 'SessionStart, SubagentStart, PostModelSwitch \\| Context only|PreModelSwitch` accepts'
---

# No hook sets a session's model at startup

A SessionStart hook can only add context, a first message, a title, watched
paths, or reload skills. PreModelSwitch fires only on switches the user or a
client requests (`/model`, the picker, `/config`, `set_model`), and can only
allow, ask, or block. Neither substitutes a model; so a session's own model is
fixed by how it was launched, or rerouted per request.
