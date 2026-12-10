# When the session's focus becomes clear

Name the session for the work it holds: `claude-rename <name>`. The name
lands at the user's next prompt (a UserPromptSubmit hook applies it); say
so in a clause, not a paragraph.

- Short, kebab-case, the token the user would `ls` for: `cc-rename`,
  `gha-bpr`, `voice-notation`. Not a sentence, not a uuid.
- A name the user typed outranks yours: the tool refuses to replace one
  without `--force`. Don't force it unless asked.
- Rename when the focus moves, not when it wobbles.
