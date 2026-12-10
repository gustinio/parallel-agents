# parallel-agents

A terminal setup for working with several AI coding agents in parallel, using only the keyboard.

Agents often take minutes per task, so it pays to run two at once. In separate terminal tabs, though, it's easy to lose track of which one is waiting for you. Run `pa` in any repo and one command opens them side by side, with a shell below for reviewing, testing and Git. You can watch both, answer whichever asks, and check their work as it comes in.

```
+-------------------+-------------------+
| agent             | agent             |
+-------------------+-------------------+
| shell: review, tests, git             |
+---------------------------------------+
```

The layout is a starting point. The included tmux config turns the tmux shortcuts into single Alt keys, so you can reshape it as you work, without the mouse or the Ctrl+B prefix: split off a new pane, resize panes, zoom in on one agent's chat, open a new window, or jump between them.

It's one short bash script and a tmux config, easy to read and change.

## Install

Works on Linux, macOS and Windows (WSL). You need [tmux](https://github.com/tmux/tmux) 3.1+, Git, [fzf](https://github.com/junegunn/fzf) (for `wts`) and an agent CLI such as [Claude Code](https://code.claude.com) or Codex.

```bash
git clone https://github.com/gustinio/parallel-agents.git ~/dev/parallel-agents
```

Then add to `~/.bashrc`:

```bash
export PATH="$HOME/dev/parallel-agents:$PATH"
source "$HOME/dev/parallel-agents/parallel-agents.bash"   # pa and wts
```

For the [shortcuts](#shortcuts), add to `~/.tmux.conf` (optional):

```tmux
source-file ~/dev/parallel-agents/tmux.conf
```

## Use

```bash
pa                    # start or reattach to this project's session, with claude
pa codex              # same, with codex
pa codex ~/code/app   # another project, from anywhere
wts                   # jump to one of the project's worktrees
```

`pa` starts a session for the project, or reattaches if one is already running. Detach with Alt+Shift+X (Ctrl+B then D without the included config) and the agents keep going. Run `pa` again to get back.

Both agents start in the project folder. To keep them out of each other's way, have each one work in its own Git worktree, a separate copy of the project: ask the agent, or make it a rule in the project's `AGENTS.md`. In the shell pane, `wts` gives a searchable list of the worktrees, so you can jump into one to review and test it.

## Shortcuts

Alt works on panes and windows, Alt+Shift on the whole session. New panes and windows open in the current folder.

| Shortcut         | Action                                     |
| ---------------- | ------------------------------------------ |
| Alt+arrows       | Move between panes                         |
| Alt+Shift+arrows | Resize a pane                              |
| Alt+V or Alt+\|  | Split side by side                         |
| Alt+S or Alt+-   | Split top and bottom                       |
| Alt+Z            | Zoom a pane in and out                     |
| Alt+X            | Close a pane (asks first)                  |
| Alt+N            | New window                                 |
| Alt+1 ... Alt+9  | Go to window 1 to 9                        |
| Alt+Shift+X      | Detach (the agents keep running)           |
| Alt+Shift+K      | Kill the session (asks first)              |
| Alt+Shift+R      | Reload the tmux config after you change it |

Alt+| only works if your keyboard types `|` without AltGr. The letters work everywhere.

## Customize

| To change                           | Edit                                                  |
| ----------------------------------- | ----------------------------------------------------- |
| The default agent                   | `export AGENT=codex` in `~/.bashrc`                   |
| A different agent per pane          | `parallel-agents`, the `send-keys` lines under Layout |
| Panes, sizes, extra windows         | `parallel-agents`, section Layout                     |
| Shortcuts, status bar, window names | `tmux.conf`, `tmux-window-name`                       |
| The `pa` alias, `wts`               | `parallel-agents.bash`                                |

## Star

Useful? Star it so more people can work faster with parallel agents.

## License

MIT, see [`LICENSE`](LICENSE).
