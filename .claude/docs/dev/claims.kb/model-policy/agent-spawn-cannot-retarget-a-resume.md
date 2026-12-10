---
label: SPAWN_RESUME
standing: bare
verify: curl -sSL https://code.claude.com/docs/en/plugins/mods/reference.md | grep -n 'Claude Code ignores the change'
---

# A mod's `agent.spawn` cannot retarget a resumed sub-agent

`agent.spawn` fires as a sub-agent or teammate starts, and `next({ ...e, model
})` sets its model. It also fires when a stopped sub-agent resumes (for
example by SendMessage), but there a changed model is ignored: the hook can
only refuse the run.
