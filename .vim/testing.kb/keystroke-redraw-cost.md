---
last-tested: "2026-12-06"
result: pass
scope: redraw-cost
---

# Keystrokes stay cheap for the terminal

Measures what a stream of keystrokes costs the outer terminal: the bytes tmux
sends an attached client per key, plus nvim's CPU. At key-repeat rate
(~19/s), tens of KB per key put hterm behind: the cursor vanishes while a key
is held and jumps when it is released. Re-run after changing tmux (version or
`.tmux.conf`), the colorscheme, `termsync`, highlight options, or anything
that runs per keystroke.

## Procedure

```bash
b=~/.vim/testing.kb/keystroke-redraw-cost.d/bench.sh
bash $b clean 'C-e C-y' --clean
bash $b config 'C-e C-y'
```

The key cycle is the workload; extra args go to nvim. The baseline below uses
`l h`, `j k`, `C-e C-y`, and `x BSpace` with `-c startinsert`; to probe a
specific surface, send the keys that exercise it.

## Expected

No `config` row above ~15 KB/key, and none more than ~2x its row below.
Known drivers of bytes/key:

- **`termsync`** (nvim's default) inside tmux: tmux repaints every line
  changed during a sync block in full, where it would otherwise forward
  nvim's minimal update. A scroll changes every line, so it costs ~18x more
  with sync on; tmux before 3.8 repaints the whole pane after every block.
  `~/.vimrc.d/0020-basics.vim` sets `notermsync` when `$TMUX` is set.
- **An always-visible `cursorcolumn`**: every horizontal move changes every
  line, ~15 KB/key with sync on. The cursorline plugin shows the column only
  while the cursor rests.

`TERM` inside tmux (`xterm-256color` against `tmux-256color`) moves results by
under 5%. To see which cells a bad run repaints, `repr()` a slice of
`~/trash/keystroke-redraw-cost/LABEL/client.out`.

## Last result (2026-12-06)

tmux 3.8, nvim 0.12.4, 209x46 pane. Bytes/key (nvim ms CPU/key):

| keys       | `clean`    | `config`   | `config` + `-c 'set termsync'` |
|------------|------------|------------|--------------------------------|
| `l h`      | 300 (1.3)  | 246 (1.9)  | 601 (2.3)                      |
| `j k`      | 300 (1.3)  | 928 (2.1)  | 956 (2.6)                      |
| `C-e C-y`  | 6417 (2.9) | 628 (3.9)  | 11687 (3.0)                    |
| `x BSpace` | 328 (8.6)  | 300 (7.6)  | 956 (3.3)                      |

`l` alone on tmux 3.7b: ~27,000 B/key.
