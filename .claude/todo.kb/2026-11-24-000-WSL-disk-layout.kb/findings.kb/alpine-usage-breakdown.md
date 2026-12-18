# Where Alpine's 69G goes

Measured 2026-11-24 with `du -xh --max-depth=1` (a few root-only
directories were unreadable and are left out).

- `/nix`: 25G
- `~/claude`: 15G, of which `deadlock/` is 14G:
  - `deadlock/trash/`: 8.5G, mostly `unit-002` at 5.9G and `vo-transcripts`
    at 1.8G
  - `deadlock/data/`: 4.3G, mostly `vpk/citadel` at 2.8G. This is extracted
    game data that redo rebuilds.
  - `deadlock/.venv`: 0.6G
- `~/.cache`: 7.4G
- `~/.npm`: 4.6G
- `~/.rustup`: 3.5G
- `~/repo`: 3.5G
- `/tmp`: 2.8G
- `/home/linuxbrew`: 1.8G

The deadlock project's live data is small. What it really leaves behind is
large intermediates in `trash/`. Those are cold, so they are a natural
candidate for D:.
