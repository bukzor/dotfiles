# Before spawning a tmux window

Occasion: any `tmux new-window`, `split-window` or `new-session` that runs a
program, most often a Claude session.

> [!@bukzor] 2026-12-09: "when spawning a tmux window, please include a shell,
> so that backgrounding (ctrl-z) doesn't hang the tmux window, gives a shell."

Run the program through `tmux-spawn`, which opens the window on the default
shell and types the quoted command into it. Any argument survives byte-exact:

    tmux-spawn -t tea -n NAME -c DIR -- claude -n NAME 'the prompt'

It prints the window target. Never pass the program to `tmux new-window` itself.

Recovering a window that was started without a shell and hangs after ctrl-z:
from another window, `kill -CONT` the pane's pid
(`tmux display -p -t TARGET '#{pane_pid}'`).
