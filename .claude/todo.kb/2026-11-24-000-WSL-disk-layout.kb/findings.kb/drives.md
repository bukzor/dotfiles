# Drives

Measured 2026-11-24 with `Get-PhysicalDisk` and `df -h /mnt/c /mnt/d`.

| Drive | Device | Type | Size | Free |
|---|---|---|---|---|
| C: | WDC WDS500G2B0C | NVMe SSD | 465G | 82G |
| D: | Seagate ST1000DM010 | SATA HDD (spinning) | 932G | 293G |

D: is slow because it is a spinning disk, and random I/O is where that
costs most. Most Linux root-filesystem work is random small-file I/O: git,
the nix store, `node_modules`, `.venv`. Large sequential files are where the
HDD comes closest to the SSD.
