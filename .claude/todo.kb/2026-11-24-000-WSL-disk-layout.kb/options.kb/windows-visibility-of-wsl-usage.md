# Seeing WSL disk usage from Windows

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **adopt the cheap parts**.
> The rest is untested.

- Anything placed through `./bulk-on-d-via-drvfs.md` is a native NTFS file,
  so it is fully visible.
- Inside the vhdx, WizTree/WinDirStat can be pointed at
  `\\wsl.localhost\Alpine\`. It will be slow, because every file is read
  over 9p, and it is untested here.
- For anything detailed, a Linux tool such as `gdu` or `ncdu` run inside
  Alpine is faster and more accurate. It sees through nix hardlinks and
  doesn't cross into `/mnt` with `-x`.
