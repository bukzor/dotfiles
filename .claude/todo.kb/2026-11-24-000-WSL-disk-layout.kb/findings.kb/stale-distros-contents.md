# What the stale distros contain

Measured 2026-11-24. I booted each distro as root and listed `/home`,
`/root`, the newest user files, shell histories, and git repos. Then I shut
it down. Booting updated each vhdx's last-write time.

- **Ubuntu** (24.04.2, 1.2G used): only the skeleton dotfiles from
  2025-08-02. No shell history, no repos.
- **Ubuntu-24.04** (24.04.3, 1.3G used): only skeleton dotfiles from
  2025-09-06. The whole history is 23 bytes.
- **portable-devenv** (24.04.3, 2.2G used, nix installed): one repo,
  `~/repo/prototyping--portable-dev-env`. It is clean, and `main` matches
  `origin/main` at `f2f45b9` (github.com/bukzor/prototyping--portable-dev-env).
  It also holds an SSH key, `~/.ssh/id_ed25519`, with fingerprint
  `SHA256:mi4z0smGlqwGKggn9jximX/quhS4yz3En0sozfKLz8w`, comment
  `bukzor@buck-win10`. That key was probably added to GitHub, given the
  `git clone git@github.com:` lines in its history.
- **alpine-minirootfs-3.17.2-x86_64** (14M used): an empty `/home/bukzor`.

Leftover folders, not distros:

- `C:\Users\worki\wsl\alpine-minirootfs-3.17.2-x86_64.tar\`: an empty
  directory from 2023-07
- `D:\WSL\`: `Alpine0\`, `alpine1\`, `Alpine3.17.2\`, and a 38-byte
  `Alpine.zip`, all from 2023-03 and empty or near-empty
