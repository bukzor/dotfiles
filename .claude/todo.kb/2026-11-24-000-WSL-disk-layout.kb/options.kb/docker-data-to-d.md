# Docker's data

> [!@bukzor] 2026-11-24: "my guess is all the other WSL and docker images are
> stale cruft, but i'd like to go have a look and verify." Verdict:
> **remove**, once you've had a look yourself.

Docker Desktop was already uninstalled. What's left on disk is its 3.8G data
disk plus several folders (`../findings.kb/docker-desktop-leftovers.md`).
Moving that to D: would just be moving cruft. Instead:

- `wsl --unregister docker-desktop-data`
- delete the leftover folders

If Docker is ever needed again, set its Settings, then Resources, then
"Disk image location" to `D:\WSL\docker`. That is Docker's own supported way
to move its disk; `wsl --manage --move` is not.
