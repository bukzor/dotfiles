---
managed-by: Skill(llm-subtask)
status: open
cost-benefit-sweh:
  timebox: 2.5
  benefit-2w:
    "@value": 0.4
    rationale: >-
      PowerShell is written often here and has no authoring rules, so each
      script restarts from defaults. A copy of the Python rules would drift;
      factoring first lets one policy serve every language. Crosses
      threshold when PowerShell moves into packages/psgallery.
---

# Factor the language-agnostic code-writing policy, then a PowerShell authoring trigger

The user, 2026-12-21: content "written with python/bash in mind, but is
better expressed as a central language-agnostic policy, which a
powershell-authoring must-read/reference can/should reuse".

- [ ] Inventory (done in chat, re-verify): `reference.kb/python/style.md`
  (small functions, pure vs impure, assertions, minimal try, fail hard,
  explicit else; its "command = function + main" duplicates
  `design-rules.kb/cli.kb/`), `reference.kb/python/tdd.md` (agnostic parts
  belong in `must-read.kb/before/writing-tests.md`),
  `reference.kb/bash-conventions.md`, `must-read.kb/before/writing-python-code.md`
  (duplicates `editing-documentation.md`).
- [ ] Move the agnostic rules to `design-rules.kb/`; leave the Python and
  Bash files holding only what is language-specific, pointing up.
- [ ] Finish the held `must-read.kb/before/writing-PowerShell-code.md`
  against the factored policy, plus `design-rules.kb/powershell.kb/`.
  Its test command waits on the pc-forensics toolchain todo.
