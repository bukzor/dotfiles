---
label: FUNCTION_MAIN
standing: user
force: should
authority:
  address: c2c75d77
  words: a 'plain old', well-typed function, of a name exactly matching the cli
    (dashes become underscores); main is charged with the sole task of adapting
    that function to CLI conventions, UI/UX of cli
  about: the shape of every command
---

# A command is a plain function plus a main that adapts it

The work is a plain, well-typed function named exactly as the command,
dashes become underscores. `main` only adapts that function to the
command line's conventions.

> [!@bukzor] 2026-12-15, c2c75d77: "a 'plain old', well-typed function, of a name
> exactly matching the cli (dashes become underscores)" / "`main` is
> charged with the sole task of adapting that function to CLI
> conventions, UI/UX of cli"
