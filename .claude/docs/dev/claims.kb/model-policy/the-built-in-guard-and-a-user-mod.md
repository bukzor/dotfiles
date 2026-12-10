---
label: GUARD
standing: open
---

# Does the built-in guard skip a user-installed mod's hooks here?

Where the built-in guard loads (Team and Enterprise logins), hooks of a mod
the user installed may be passed over. Whether this login loads it decides
whether a user-installed mod can enforce anything. A probe closes it.
