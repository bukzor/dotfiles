# Put cold bulk files on D: through `/mnt/d`

> [!@bukzor] 2026-11-24, approved ("sounds good to me"). Verdict: **adopt**. The path name is
> your call.

Create `D:\bulk\`, link `~/bulk -> /mnt/d/bulk`, and keep cold, large files
there: archives, tarballs, backups, retired intermediates.

Good things:

- It needs no setup and survives restarts. `/mnt/d` mounts automatically.
- Windows sees these files natively, so WizTree/WinDirStat count them. That
  covers part of the visibility goal.

Limits:

- drvfs (9p) is slow per file on top of the HDD's slowness, so it suits
  files that are few and large, not many and small.
- It doesn't keep Linux permissions or symlinks reliably (`/mnt/d` is
  mounted without `metadata`). It isn't suitable for git repos, `.venv`
  directories, or redo trees.

First candidates:

- `C:\Users\worki\trash\alpine.tgz` (2.5G)
- `C:\Users\worki\wsl\ubuntu-24.04-clean.tar` (1.2G)
- the large entries in `~/claude/deadlock/trash/` (`unit-002` 5.9G,
  `vo-transcripts` 1.8G). Whether those go there or get deleted is the
  deadlock project's call.
- the `--export` backups from `./cap-alpine-vhdx.md`
