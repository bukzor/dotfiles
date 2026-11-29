---
label: WRAPPER
standing: agent
why:
  - ../architecture.kb/home-venv.md
  - ../requirements.kb/transparent.md
  - ../requirements.kb/no-prompt.md
verify: "cd / && python -c 'import os, sys; assert sys.prefix == os.path.expanduser(\"~/.venv\"), sys.prefix'"
---

# `~/bin/python` (with `python3` as a symlink) execs `uv run`

    exec uv run --quiet --project ~ --frozen --managed-python python "$@"

- `--project ~` takes the configuration, environment, and dependencies from
  `~` and keeps the caller's working directory. `--directory ~` would
  change the working directory.
- `--frozen` syncs from `~/uv.lock` and never rewrites it.
- The wrapper runs `brew install uv` first if uv is missing, and `~/bin/brew`
  installs Homebrew first if that is missing.
- It costs about 11 ms per call.
