# Install new distros on D: by default

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **adopt**.

Add `distributionInstallPath=D:\\WSL` under `[general]` in
`C:\Users\worki\.wslconfig`
(`../findings.kb/wslconfig-path-and-size-defaults.md`). New distros here are
experiments, so they belong on the big, slow disk. One that turns into a
daily driver can be moved with `--manage --move`. Add `defaultVhdSize` too,
so that no new distro can grow past what its drive can hold.

This is how "move WSL appdata to D:, including future distros" can actually
be done.
