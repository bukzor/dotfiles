# `.wslconfig` defaults for new distros

Sourced 2026-11-24 from
[wsl-config](https://learn.microsoft.com/en-us/windows/wsl/wsl-config).

- `[general] distributionInstallPath`: the default directory for newly
  installed distros. The default is `%LocalAppData%\wsl`.
- `[wsl2] defaultVhdSize`: the maximum virtual-disk size for new distros. The
  default is 1T.

Both apply only to distros installed or imported after the setting is in
place. A change takes effect after `wsl --shutdown`. For a single install,
`wsl --install --location` overrides the path.

`C:\Users\worki\.wslconfig` currently sets only networking keys. It is not
tracked by the Windows-home git repo.
