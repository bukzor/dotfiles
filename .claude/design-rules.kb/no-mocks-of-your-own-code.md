---
label: NO_SELF_MOCKS
standing: user
force: should
authority:
  address: c2c75d77
  words: tests of self-owned code that need mocks is a smell that things are ill-factored.
  about: testing
---

# Mocking your own code is a smell of ill-factoring

A test of self-owned code that needs a mock says the code is ill-factored.
Fakes of a vendor's binaries are not such mocks.

> [!@bukzor] 2026-12-15, c2c75d77: "My own policy: tests of self-owned code that
> need mocks is a smell that things are ill-factored."
