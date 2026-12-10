---
label: UI_ASK
standing: bare
verify: curl -sSL https://code.claude.com/docs/en/plugins/mods/events.md | grep -nE 'ui.ask. rejects in a .claude -p. run|Keep the wait inside'
---

# A mod can wait on the owner's answer

`$.ui.ask(question, options)` resolves to the chosen or typed answer, and the
wait does not count against the hook's time limit. It rejects in a `-p` run,
or when the owner dismisses the question.
