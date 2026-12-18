# VHDX inventory

Measured 2026-11-24 with `ls -l` and the `HKCU\...\Lxss` registry
`BasePath` values.

| Distro | File size | Last write | Base path |
|---|---|---|---|
| Alpine (primary, running) | 99.0G | live | `C:\Users\worki\AppData\Local\Packages\36828agowa338.AlpineWSL_my43bytk1c4nr\LocalState` |
| docker-desktop-data | 3.8G | 2023-03-12 | `C:\Users\worki\AppData\Local\Docker\wsl\data` |
| portable-devenv | 2.8G | 2025-09-07 | `C:\Users\worki\wsl\portable-devenv` |
| Ubuntu-24.04 | 1.4G | 2025-09-07 | `C:\Users\worki\AppData\Local\wsl\{6ecd2f87-…}` |
| Ubuntu | 1.4G | 2025-08-04 | `C:\Users\worki\AppData\Local\wsl\{fce2923e-…}` |
| alpine-minirootfs-3.17.2-x86_64 | 0.1G | 2023 (booted once by a probe on 2026-11-24) | `C:\Users\worki\wsl\alpine-minirootfs-3.17.2-x86_64` |

Inside Alpine, ext4 has 69G in use, so the Alpine vhdx holds about 30G of
space that was freed but never returned to Windows. Alpine's virtual disk is
251G. Each of the other distros reports about 1T.

Large non-VHDX files on C: from the same survey:

- `C:\Users\worki\trash\alpine.tgz`: 2.5G, 2023-06
- `C:\Users\worki\wsl\ubuntu-24.04-clean.tar`: 1.2G, 2025-09

WSL version 3.0.5.0, kernel 6.18.58.1.
