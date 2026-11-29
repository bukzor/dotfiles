---
label: UV_TOOLS
standing: open
why:
  - ../goals.kb/home-member.md
  - ../goals.kb/latest.md
---

# Where do Python CLI tools from outside the home workspace live?

Today `uv tool install` places them in `~/.local/share/uv/tools/` with their
commands in `~/.local/bin`. Each has its own interpreter: bukzor-tools runs
on 3.14.3 and git-filter-repo on 3.12.12. Nothing in the dotfiles records
which tools a host should have; `.config/sh/rc.d/upstream-replies.sh` only
mentions `uv tool install .` in a comment. uv itself has no manifest: no
`uv tool sync`, and no installing from a file. The candidates:

- **`uv` entries in the Brewfile.** Homebrew Bundle supports
  `uv "name", with: [...], source: "git+https://..."`. It rejects local
  sources (paths, `file://`), so bukzor-tools needs a `git+https://`
  `source:`. On a fresh install it sets `UV_PYTHON` to the newest Homebrew
  Python, unconditionally (`Library/Homebrew/bundle/extensions/uv.rb`). On
  a musl host that is a glibc build, so a tool whose wheels ship standalone
  executables fails as LIBC describes, and tool interpreters fall outside
  UV_OWNS. Pure-Python tools are unaffected.
- **A tool list plus `uv tool install`.** uv keeps choosing the
  interpreter; the dotfiles maintain the list.
- **Each tool as a member or dependency of the home workspace.** The tools
  come under HOME_MEMBER and LATEST, at the cost of one dependency
  resolution shared by all of them.

Recommendation: the Brewfile, since both of today's tools are pure Python.
Settled by the owner's ruling.
