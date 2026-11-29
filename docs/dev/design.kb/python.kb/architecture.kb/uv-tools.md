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
mentions `uv tool install .` in a comment. The candidates:

- keep `uv tool` and record the list, in a setup script or a bundle file
- make each tool a member or dependency of the home workspace

Making them workspace members would put them under HOME_MEMBER and LATEST,
at the cost of a single dependency resolution shared by all of them.
Settled by the owner's ruling.
