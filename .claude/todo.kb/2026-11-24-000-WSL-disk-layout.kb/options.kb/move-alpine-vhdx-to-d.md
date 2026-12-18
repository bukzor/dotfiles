# Move Alpine's vhdx to D:

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **reject**.

D: is a spinning HDD (`../findings.kb/drives.md`). Alpine's root filesystem
runs git, the nix store, cargo, and npm, which is random small-file I/O, the
HDD's worst case. Every shell and every Claude session would get slower.
`./cap-alpine-vhdx.md` deals with the danger of filling C:, and the options
for putting bulk data on D: deal with the space. That leaves no reason to
pay the speed cost on the whole system.

If D: is ever replaced with an SSD, reverse this verdict.
