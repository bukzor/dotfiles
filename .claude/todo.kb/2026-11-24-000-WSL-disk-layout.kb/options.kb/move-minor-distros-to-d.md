# Remove the minor distros

> [!@bukzor] 2026-11-24: "my guess is all the other WSL and docker images are
> stale cruft, but i'd like to go have a look and verify." Verdict:
> **remove**, once you've had a look yourself.

The four stopped distros are portable-devenv, Ubuntu, Ubuntu-24.04, and
alpine-minirootfs. Together they take about 6G of C:
(`../findings.kb/vhdx-inventory.md`), and none of them holds anything unique
(`../findings.kb/stale-distros-contents.md`). For each one:

1. `wsl --export <name> D:\WSL\backup\<name>-<date>.tar`. This is cheap
   insurance; D: has plenty of room.
2. `wsl --unregister <name>`

portable-devenv holds an SSH private key. Remove its public key from GitHub
afterwards (`../findings.kb/stale-distros-contents.md`).

alpine-minirootfs is the test subject for the `--resize` probe, so remove it
after that probe has run.

If one of them is wanted after all, `wsl --import` from the tar to
`D:\WSL\<name>` brings it back.
