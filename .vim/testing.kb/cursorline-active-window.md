---
last-tested: "2026-12-06"
result: pass
scope: cursorline
---

# The active window has a cursorline, and a cursorcolumn only at rest

Verifies `pack/invented-here/start/cursorline`: the active window shows
`cursorline` from startup, `cursorcolumn` appears once the cursor rests for
`updatetime` and clears on the next move, and an inactive window shows
neither. Re-run after editing the plugin or anything that sets these options.

## Procedure

```bash
bash ~/.vim/testing.kb/cursorline-active-window.d/probe.sh
```

## Expected

```
startup cul=1 cuc=0
just-moved cul=1 cuc=0
idle-1s cul=1 cuc=1
inactive-window cul=0 cuc=0
```

`startup` shows no column even after idling: nvim fires no `CursorHold`
before the first keystroke.

## Last result (2026-12-06)

As expected, nvim 0.12.4 under tmux 3.8.
