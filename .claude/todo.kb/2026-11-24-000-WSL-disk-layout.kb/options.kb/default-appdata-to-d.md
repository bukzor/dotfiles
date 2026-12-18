# Move AppData to D: by default

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **reject**.

Windows doesn't support relocating `AppData\Local`. Redirecting it breaks
Store/UWP apps and anything that hard-codes the path. It would also put
every app's cache and index files on the HDD. The things on C: that are
actually large are virtual disks, and each has its own supported way to move
it: `./default-new-distros-to-d.md`, `./move-minor-distros-to-d.md`, and
`./docker-data-to-d.md`.
