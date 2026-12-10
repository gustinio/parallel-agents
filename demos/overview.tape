# parallel-agents overview demo
# Record with: vhs demos/overview.tape
# Shows: pa opens two agents and a shell, give each agent a task, zoom in on an
# agent's answer, jump to a worktree with wts and run its
# tests, split off a pane for a quick question to Claude and close it, then
# detach. It ends on the opening screen, so the video loops.
# Keys use the Ctrl+B prefix versions, which VHS sends reliably.
# While Claude works, the recording is hidden and Wait resumes it once Claude
# prints "done", so the video skips the waiting.

Output demos/overview.mp4
Output demos/overview.gif

# Look: my Terminal.app profile "Midnight Sun" with SF Mono
Set Shell "zsh"
Set FontFamily "SF Mono"
Set FontSize 16
Set Width 1400
Set Height 800
Set Padding 16
Set TypingSpeed 30ms
Set Framerate 30
Set Theme { "name": "Midnight Sun", "black": "#20262e", "red": "#d65b67", "green": "#8cbf8f", "yellow": "#eebd66", "blue": "#5d96d4", "magenta": "#ba8ecc", "cyan": "#6cc5ca", "white": "#c4ccd4", "brightBlack": "#4a5560", "brightRed": "#ea858f", "brightGreen": "#b3deb3", "brightYellow": "#fedc98", "brightBlue": "#8cb9ea", "brightMagenta": "#d8b5e5", "brightCyan": "#9ae1e2", "brightWhite": "#f2f0ea", "background": "#0e1318", "foreground": "#e0dcd4", "selection": "#2c3945", "cursor": "#f2a267" }

# --- Hidden setup: a small throwaway repo ------------------------------------
Hide
Type "source demos/setup.sh"
Enter
Sleep 2s
Show

# --- Start: pa opens two agents and a shell ------------------------------------
Sleep 1s
Type@200ms "pa"
Sleep 700ms
Enter
Sleep 700ms
# Skip Claude starting up: resume once both agents show their prompt
Hide
Wait+Screen@30s /(?s)auto mode on.*auto mode on/
Sleep 300ms
Show
Sleep 600ms

# --- Give each agent a task ----------------------------------------------------
# Up from the shell goes to the agent used last, the right one
Ctrl+B
Up
Sleep 2s
Type@25ms "Add tests for add_task in a new git worktree named add-tests"
Sleep 400ms
Enter
Sleep 1s

Ctrl+B
Left
Sleep 2s
Type@25ms "Build a way to mark tasks as done, in a new git worktree named mark-done"
Sleep 400ms
Enter
Sleep 2.5s
Hide
Wait+Screen@150s /(?s)done \d.*done \d/
Show
Sleep 1.5s

# --- Zoom in to read the agent's answer full screen, then zoom out -------------
Ctrl+B
Type "z"
Sleep 3.5s
Ctrl+B
Type "z"
Sleep 2.2s

# --- Jump to the tests worktree and run the agent's tests ----------------------
Ctrl+B
Down
Sleep 2s
Type@120ms "wts"
Sleep 300ms
Enter
Sleep 2.2s
Type@120ms "tests"
Sleep 800ms
Enter
Sleep 600ms
Type@50ms "python3 -m unittest"
Sleep 300ms
Enter
Sleep 2.5s

# --- Split off a pane for a quick question to Claude, then close it -----------
Ctrl+B
Type "v"
Sleep 2s
Type "claude"
Enter
Hide
Wait+Screen@30s /(?s)auto mode on.*auto mode on.*auto mode on/
Sleep 300ms
Show
Type@25ms "What do the new tests check? One sentence."
Sleep 400ms
Enter
Sleep 1s
Hide
Wait+Screen@60s /(?s)done \d.*done \d.*done \d/
Show
Sleep 2.5s
Ctrl+B
Type "x"
Sleep 2.2s
Type "y"
Sleep 1.2s

# --- Detach, and back to the opening screen so the video loops -----------------
Ctrl+B
Type "X"
Sleep 1.7s
Hide
Wait+Screen@10s /detached/
Sleep 200ms
Type "intro"
Enter
Sleep 300ms
Show
Sleep 1s

# --- Hidden cleanup: stop the demo tmux server and delete the demo repo --------
Hide
Type "tmux kill-server; rm -rf /tmp/pa-demo"
Enter
Sleep 500ms
