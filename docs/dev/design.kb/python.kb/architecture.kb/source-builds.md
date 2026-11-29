---
label: SOURCE_BUILDS
standing: agent
verdict: retired
why:
  - uv-owns.md
---

# ~~Build interpreters with pyenv or from CPython source~~

The deleted `setup/brew/python.sh` (pyenv against a Homebrew sysroot) and
`setup/debian/python.sh` (a from-source build linked over `~/bin/python`)
did this. uv's prebuilt builds cover every version, on both libcs, with no
toolchain.
