---
label: JSONL_PLAIN
standing: user
force: should
why:
- read-stdin-write-stdout.md
authority:
  address: c2c75d77
  words: 'I''d much prefer to arrange policy such that, naturally, this amounts
    to: for result in ...: io.write(json.dumps(result), "\n") (or its moral equivalent)'
  about: how a command emits JSON lines
---

# Emitting JSON lines is a plain loop

Policy is arranged so that complying is ordinary code, with no framework:

```python
for result in ...:
    io.write(json.dumps(result), "\n")
```

> [!@bukzor] 2026-12-15, c2c75d77: "I'd much prefer to arrange policy such that,
> naturally, this amounts to [the loop above] (or its moral equivalent).
> I think that's achievable."
