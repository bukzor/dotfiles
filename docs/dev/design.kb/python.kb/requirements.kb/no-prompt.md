---
label: NO_PROMPT
standing: agent
why:
  - ../goals.kb/lazy.md
  - transparent.md
---

# Setup never prompts

Setup reports what it is doing on stderr and never asks a question, because
a python's stdin may be the program it is about to run.
