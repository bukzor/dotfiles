# Docker Desktop is already uninstalled; leftovers remain

Measured 2026-11-24.

- No Uninstall registry entry (HKLM or HKCU) mentions Docker.
- `C:\Program Files\Docker\Docker\` contains no `.exe` files: no
  `Docker Desktop.exe`, no `InstallerCli.exe`. Only `.pdb` and `.config`
  files and a `frontend\` folder remain, dated 2025-12-25.
- `docker-desktop-data` is still registered with WSL. Its vhdx
  (`%LOCALAPPDATA%\Docker\wsl\data\ext4.vhdx`, 3.8G) was last written
  2023-03-11.
- Folder sizes as measured by step 010 of the handoff:
  - `%LOCALAPPDATA%\Docker`: 3.67G, mostly the vhdx; newest file 2025-12-24
  - `%ProgramFiles%\Docker`: 1.62G
  - `%APPDATA%\Docker`: 12M
  - the rest: under 1M
- Other leftover folders: `%LOCALAPPDATA%\Docker`, `%APPDATA%\Docker`,
  `%APPDATA%\Docker Desktop`, `C:\ProgramData\DockerDesktop`, and
  `%USERPROFILE%\.docker`.

The Alpine distro's Store app (`36828agowa338.AlpineWSL` 3.17.0.0) is
installed. Its `LocalState` folder holds Alpine's vhdx. Uninstalling or
resetting that app would delete the vhdx along with it. This is a Windows
packaging behavior I'm inferring, not something I tested.
