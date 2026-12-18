# Make Alpine's vhdx sparse

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **reject**.

A sparse vhdx would return freed space to Windows automatically, which is
exactly the problem. But Microsoft itself gates the feature behind
`--allow-unsafe` because of data-corruption reports. It also turns off
compaction, and users report it often doesn't shrink the file anyway
(`../findings.kb/sparse-vhd-gated-as-unsafe.md`). Gambling the primary
distro on it isn't worth it. Revisit if a WSL release removes the gate.
