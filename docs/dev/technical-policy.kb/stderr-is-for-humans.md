---
label: STDERR_FOR_HUMANS
standing: user
force: should
why:
  - ../design.kb/rational.md
authority:
  address: 21ee56da
  words: "stderr is 'for humans' and 'should not' be used to affect dataflow/results of programs"
  about: what a program's stderr may carry, and who may read it
---

# stderr is for humans

stderr carries messages for people. No program's results depend on it.
