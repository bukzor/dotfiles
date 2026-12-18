# Whether `--resize` can shrink is unverified

As of 2026-11-24 this is open.

- Microsoft's documentation only describes growing a disk.
  [disk-space](https://learn.microsoft.com/en-gb/windows/wsl/disk-space)
- One third-party source says outright: "You can only increase the size, not
  decrease it."
  [Octasoft](https://wsl-ui.octasoft.co.uk/blog/managing-wsl-disk-space)
- The probe I tried here was blocked (see
  `./manage-disk-ops-need-vm-shutdown.md`).

To settle it, in PowerShell after `wsl --shutdown`, run
`wsl --manage alpine-minirootfs-3.17.2-x86_64 --resize 2GB`, then check
`df -h /` inside that distro. It is a 14M distro from 2023, so it is safe to
experiment on.
