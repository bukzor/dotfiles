# `wsl --manage` disk operations need the whole VM down

Observed 2026-11-24. I ran `wsl --manage alpine-minirootfs-3.17.2-x86_64
--resize 2GB` while Alpine was running. It failed with
`WSL_E_DISTRO_NOT_STOPPED` ("VHD is currently in use"), even though
`wsl -l -v` showed the target distro as Stopped.

So `--resize` needs `wsl --shutdown`, which kills every distro, including
any Claude session running in Alpine. That rules out running it from inside
Alpine. `--move` and `--compact` probably behave the same way (inferred, not
tested). Run all three from PowerShell with WSL shut down.

`wsl.exe --help` on 3.0.5 lists `--manage` options `--move`, `--set-sparse`,
`--set-default-user`, `--resize`, and `--compact`.
