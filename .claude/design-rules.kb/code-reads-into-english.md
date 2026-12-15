---
label: CODE_READS_INTO_ENGLISH
standing: user
force: should
---

# Code reads into English

Read each declaration aloud as a statement about the thing it names. If the
statement is false, vague, or needs a paragraph to defend, the code is wrong:
rename it, retype it, or remove it.

```python
class Response:
    number: RequestNumber   # "Every response has a number, which is a RequestNumber."

class Request:
    response_as: Kind[Message]   # "Every request has a 'response as', which is
                                 # the kind of a message."  -- says nothing
```

Diagnostic: a field, parameter or type you can only explain by describing
the mechanism that uses it.

Judge a library's names where a caller writes them: how user code reads is
part of the design, module and interface structure included. Package, module
and member are named together, as one expression:

```python
main = bkz.cli.of(this_script_name)  # "my main is a bukzor-style CLI of this script"
```

> [!@bukzor] 2026-12-05/06, sensatim; the examples are theirs.

> [!@bukzor] 2026-12-15, c2c75d77: "name packages (and
> functions/classes/methods) for how we want the end-users' code to read."
