---
label: USAGE_IS_DOC
standing: user
force: should
why:
- ../cli.kb/help-is-the-documentation.md
authority:
  address: c2c75d77
  words: 'DOC = __doc__ ... def main(): ... usage=DOC ...'
  about: where a Python command's help comes from
---

# A Python command's usage is its module docstring

```python
"""Usage: tf-refresh-symlinks SRC DST

Point every symlink under DST at its counterpart under SRC.
"""
DOC = __doc__

def main():
    args = argparse.ArgumentParser(usage=DOC).parse_args()
```

> [!@bukzor] 2026-12-15, c2c75d77: "`DOC = __doc__` ... `def main(): ... usage=DOC ...` No?"
