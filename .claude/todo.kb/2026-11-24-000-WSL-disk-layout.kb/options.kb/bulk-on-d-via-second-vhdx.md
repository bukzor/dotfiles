# Put hot bulk data in an ext4 vhdx on D:

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **defer**.

An ext4 vhdx on D:, attached with `wsl --mount --vhd`, would give real Linux
semantics at HDD speed. That would fit a large tree of many small files that
is rebuilt rarely. The costs:

- It has to be re-attached after every WSL restart.
- It reportedly needs an elevated shell (unverified).
- Windows sees it as one opaque file.

Nothing needs it today. `deadlock/data` is 4.3G
(`../findings.kb/alpine-usage-breakdown.md`), and the 120G cap leaves room
for that. Revisit if a workload needs over 20G of hot Linux-native storage.
