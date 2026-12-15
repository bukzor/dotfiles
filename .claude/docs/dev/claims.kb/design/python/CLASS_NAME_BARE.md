---
label: CLASS_NAME_BARE
standing: bare
verify: 'python3 -c ''import types; m = types.ModuleType("bkz.user"); exec("class
  Error(Exception): pass", m.__dict__); print(repr(m.Error("x")), type(m.Error()).__name__)''  #
  prints: Error(''x'') Error'
---

# A Python class prints its bare name

`repr()` of an instance and `type(x).__name__` show the class's bare
name, so the name leaves its module whenever an object is printed or
logged. Only a traceback's last line qualifies it (`bkz.user.Error:`).
Checked 2026-12-15 on Python 3.
