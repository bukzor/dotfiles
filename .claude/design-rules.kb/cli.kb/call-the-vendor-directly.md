---
label: VENDOR_INTERFACE
standing: agent
force: should
why:
- ../../docs/dev/claims.kb/design/reuse-existing.md
- ../../docs/dev/claims.kb/design/subtract.md
- ../inline-trivial-wrappers.md
---

# Call the vendor's interface directly

Use the vendor's machine interface as it is. Wrap it only for policy the
project owns, or once duplication is seen. Where an orchestrator needs
settings the owner would not type, wrap under the vendor's own name and
set them through the environment, so the traced command is the one the
owner would type: a `bin/terragrunt` early on `PATH` that sets the
environment and execs the real `terragrunt` further along.

> [!DRAFT] agent-authored 2026-12-15, c2c75d77, vetoable
