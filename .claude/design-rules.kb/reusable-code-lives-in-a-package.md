---
label: PACKAGE_HOME
standing: agent
force: should
why:
- a-library-is-born-at-the-second-instance.md
- ../docs/dev/claims.kb/design/a-convention-makes-names-findable.md
---

# Reusable code lives at packages/{ecosystem}/{package}/

Code with a second caller, or that runs unattended, is
a package in the repo that owns it. The ecosystem is the registry the
package is shaped for, published or not, so each tool's workspace glob
is exact (`packages/pypi/*`):

- `pypi/` -- a uv project, tests beside the code
- `psgallery/` -- a manifest module (`.psd1` + `.psm1`), Pester tests,
  run by bukzor-tools' `PSGalleryWorkspace` through a root stub
  (`../must-read.kb/before/writing-PowerShell-code.md`)
- `npm/`, `crates/` -- a pnpm or cargo workspace member (names beyond `pypi`
  and `npm` are open: `~/.claude/open-questions.kb/ecosystem-directory-names.md`)

A repo whose packages are all one ecosystem still gets the level.

`packages/<ecosystem>/` holds package directories only. Tooling shared
across an ecosystem's packages (pinned dev tools, lint settings, the test
runner) lives at the repo root, as the root `pyproject.toml` holds Python's;
where it is itself reusable code, it is a package like any other.
pc-forensics' `kb-check.sh` enforces this, and bukzor-tools' pre-commit
config does by two `language: fail` hooks; a third repo that wants the
check shares one, never copies it
(`~/.claude/todo.kb/2026-12-21-003-Shared-PowerShell-workspace-runner--at-the-second-consumer.md`).

> [!@bukzor] 2026-12-21: "I expected only directories at packages/*/*."

The package's directory is its distribution name, and the distribution and
import names match as closely as the ecosystem allows.

> [!@bukzor] 2026-12-21, sensatim, on directory = distribution name rather
> than import name: "Correct. Normally I want these to exactly match, or as
> close as possible."

Diagnostic: about to copy a function between scripts, write a script
beside the thing it serves, or deploy code that has no test.

A one-shot stays with the work that needed it and imports from the
package. Deployment calls the package; it does not hold the code.

Where `git-caution` is not `personal` or `solo`, the repo's layout wins.

> [!DRAFT] agent-authored 2026-12-21, vetoable
