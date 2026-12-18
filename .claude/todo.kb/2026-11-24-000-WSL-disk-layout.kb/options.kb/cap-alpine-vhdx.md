# Cap Alpine's virtual disk at 120G

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **adopt**. This is the main fix.

C: crashes Windows when it fills. Alpine fills C: because its virtual disk
(251G) is larger than the space C: actually has (82G free plus the 99G the
vhdx already takes, about 181G). Capping the virtual disk below that figure
turns "C: fills and the session crashes" into "Linux gets ENOSPC and one
process fails". It also makes `df /` honest: its size becomes the real
limit.

The case for 120G: 69G is in use now. After compacting, C: has about 111G
free with the vhdx at about 70G. If the vhdx then grows all the way to 120G,
C: still has about 60G free for Windows' own growth. That is enough to work
with and enough to survive.

How to get there depends on `../findings.kb/resize-shrink-unverified.md`:

- **A. If `--resize` can shrink.** In PowerShell:
  `wsl --shutdown; wsl --manage Alpine --resize 120GB`, then do
  `./compact-alpine-vhdx.md`.
- **B. If it can't.** Export and re-import:
  1. Set `defaultVhdSize=120GB` under `[wsl2]` in `.wslconfig`.
  2. `wsl --export Alpine D:\WSL\backup\Alpine-<date>.tar`
  3. `wsl --import Alpine-new C:\Users\worki\wsl\Alpine <tar>`, boot it, and
     check it.
  4. `wsl --unregister Alpine`. This deletes the old vhdx; the tar is the
     backup.
  5. Re-import the tar as `Alpine`.

  The default user carries over, because `/etc/wsl.conf` sets
  `[user] default=bukzor`. Path B also compacts the disk and moves it out of
  the Store package directory in the same pass.

Either way, the export to D: is worth doing first as a backup.
