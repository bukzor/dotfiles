#!/usr/bin/env python3
"""Exit when an agent under REPO has sat idle, waiting or in shell too long.

Reads Claude Code's live-session registry (~/.claude/sessions/*.json): each
entry has a name, cwd, status and statusUpdatedAt. A (name, status, since)
seen before is not reported again, so one long wait wakes the caller once.

usage: claude_code_idle_watch.py REPO SEEN_JSON [--exclude NAME ...] [--prime]
  --prime  mark every current state seen and exit (after a manual review)
"""

import argparse
import json
import os
import time
from pathlib import Path

THRESHOLD_S = {"waiting": 3 * 60, "idle": 30 * 60, "shell": 30 * 60}
POLL_S = 60


def alive(entry: dict) -> bool:
    pid = entry.get("pid")
    try:
        stat = Path(f"/proc/{pid}/stat").read_text()
    except OSError:
        return False
    start = stat.rsplit(")", 1)[1].split()[19]
    return str(entry.get("procStart")) == start


def states(repo: str, exclude: set[str]) -> list[dict]:
    found = []
    for f in Path("~/.claude/sessions").expanduser().glob("*.json"):
        try:
            entry = json.loads(f.read_text())
        except (OSError, ValueError):
            continue
        if not entry.get("cwd", "").startswith(repo):
            continue
        if entry.get("name") in exclude or not alive(entry):
            continue
        found.append(entry)
    return found


def key(entry: dict) -> str:
    return f"{entry.get('name')}:{entry.get('status')}:{entry.get('statusUpdatedAt')}"


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("repo")
    p.add_argument("seen")
    p.add_argument("--exclude", nargs="*", default=[])
    p.add_argument("--prime", action="store_true")
    a = p.parse_args()
    seen_path = Path(a.seen)
    seen = set(json.loads(seen_path.read_text())) if seen_path.exists() else set()
    exclude = set(a.exclude)
    while True:
        now = time.time()
        hits = []
        for e in states(a.repo, exclude):
            limit = THRESHOLD_S.get(e.get("status", ""))
            since = e.get("statusUpdatedAt", 0) / 1000
            if a.prime or (limit is not None and now - since >= limit and key(e) not in seen):
                hits.append(e)
        if hits:
            for e in hits:
                seen.add(key(e))
                if not a.prime:
                    mins = int((now - e.get("statusUpdatedAt", 0) / 1000) / 60)
                    print(f"{e.get('name')}\t{e.get('status')}\t{mins}m\t{e.get('tmux', '')}")
            seen_path.write_text(json.dumps(sorted(seen)))
            return
        if a.prime:
            return
        time.sleep(POLL_S)


if __name__ == "__main__":
    main()
