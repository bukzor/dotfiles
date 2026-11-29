---
label: UV_TOOLS
standing: user
why:
  - ../goals.kb/lazy.md
  - ../goals.kb/home-member.md
authority:
  address: d1bf5615
  words: "okay. i'm convinced. please continue."
  about: the recommendation to declare uv tools in the Brewfile
---

# Python CLI tools are `uv tool` installs; the Brewfile declares the published ones

A tool published on PyPI or a git host is an `uv '<name>'` entry in
`~/Brewfile` (today, `git-filter-repo`), so `brew bundle` installs it on
every host. uv has no tool manifest of its own: no `uv tool sync`, and no
installing from a file.

The owner's own tools under development are editable installs of their
checkout, which a Brewfile cannot express: Homebrew Bundle rejects local
sources and has no editable option. Today that means
`uv tool install --editable ~/repo/github.com/bukzor/bukzor-tools`, which
installs seven local packages editable as well. A `git+https` Brewfile
entry would replace the live checkout with a GitHub snapshot.

Homebrew Bundle sets `UV_PYTHON` to the newest Homebrew Python when it
installs a tool (`Library/Homebrew/bundle/extensions/uv.rb`). That Python
is a glibc build, so on a musl host the executables bundled in its wheels
fail, as LIBC describes. Pure-Python tools are unaffected.
