# parallel-agents

A terminal setup for running several AI coding agents in parallel, using only the keyboard. It's just a short bash script and a tmux config.

![Demo: pa opens two Claude Code agents and a shell, the Alt shortcuts move between, zoom and split panes, and wts jumps to a worktree](demos/overview.gif)

- `pa` opens two agents side by side in one tmux window, with a shell below for reviewing and testing their work.
- The [tmux shortcuts](#shortcuts) let you add more agents, resize, zoom or close panes as tasks come and go.
- `wts` opens a searchable menu of the repo's Git worktrees and takes you to the one you pick.
- Each window is named after its worktree and branch, so you always know where you are.

## Why

AI agents take time to finish, so I often run several in parallel, each in its own Git worktree. Flipping between terminal tabs and cd-ing between worktrees made it hard to know where to focus, which agent was waiting for me, or where I was. With everything in one window, I can see what each agent is doing and which one needs me.

Tools like [workmux](https://github.com/raine/workmux) and [herdr](https://herdr.dev) do much more than this. The ones I've seen tended to switch the whole window from one agent to another, or show a fixed split, and I missed shortcuts to change the layout while I work. So I built a small setup instead: a short bash script and a tmux config, with shortcuts to split the view, enlarge an agent when I need to read its work, and add or close panes as tasks come and go.

Each repo gets its own session. When agents are busy with a long task, I detach and leave them running, then run `pa` in another repo to work on something else. Running `pa` in the first repo again takes me back to where I left off.

## Install

Works on Linux, macOS and Windows (WSL). You need tmux 3.1+, Git, fzf and an agent CLI such as [Claude Code](https://code.claude.com) or [Codex](https://github.com/openai/codex).

**1. Install tmux and fzf**, if you don't have them:

```bash
sudo apt install tmux fzf      # Ubuntu, Debian, WSL
brew install tmux fzf          # macOS
```

**2. Clone this repo.** It can go anywhere; this example uses `~/tools`, so change the paths in step 3 if you pick another folder:

```bash
git clone https://github.com/gustinio/parallel-agents.git ~/tools/parallel-agents
```

**3. Add `pa`, `wts` and the shortcuts**, then reload your shell:

```bash
rc=~/.bashrc   # ~/.zshrc on macOS
echo 'export PATH="$HOME/tools/parallel-agents:$PATH"' >> $rc
echo 'source "$HOME/tools/parallel-agents/parallel-agents.bash"' >> $rc
echo 'source-file ~/tools/parallel-agents/tmux.conf' >> ~/.tmux.conf
source $rc
```

Skip the `~/.tmux.conf` line if you don't want the [shortcuts](#shortcuts). If tmux is already running, load them with `tmux source-file ~/.tmux.conf`.

## Use

```bash
pa                    # start or reattach to this repo's session, with claude
pa codex              # same, with codex
pa codex ~/code/app   # another repo, from anywhere
wts                   # jump to one of the repo's worktrees
```

`pa` opens this layout, one session per repo:

```
+-------------------+-------------------+
| agent             | agent             |
+-------------------+-------------------+
| shell: review, tests, git             |
+---------------------------------------+
```

Detach with Alt+Shift+X (or Ctrl+B then D) and the agents keep running. Run `pa` again to get back.

Both agents start in the repo folder. To keep them out of each other's way, ask them to work in separate Git worktrees, or make it a rule in the repo's `AGENTS.md`. Then use `wts` in the shell pane to jump into a worktree and review or test it.

## Shortcuts

These are the tmux shortcuts I use to switch quickly between agents. Ideally they're single Alt keys, but each one also works as Ctrl+B followed by the same key, which is what I use on my Mac. A key on its own acts on panes and windows, and with Shift it acts on the whole session, except Shift+arrows, which resize a pane.

Feel free to change them to whatever suits you: add your own in `~/.tmux.conf`, below the `source-file` line, and they replace mine.

| Alt              | Ctrl+B then    | Action                           |
| ---------------- | -------------- | -------------------------------- |
| Alt+arrows       | arrows         | Move between panes               |
| Alt+Shift+arrows | Shift+arrows   | Resize a pane                    |
| Alt+V            | V              | Split side by side               |
| Alt+S            | S              | Split top and bottom             |
| Alt+Z            | Z              | Zoom a pane in and out           |
| Alt+X            | X              | Close a pane (asks first)        |
| Alt+N            | N              | New window                       |
| Alt+1 ... Alt+9  | 1 ... 9        | Go to window 1 to 9              |
| Alt+Shift+X      | Shift+X        | Detach (the agents keep running) |
| Alt+Shift+K      | Shift+K        | Kill the session (asks first)    |
| Alt+Shift+R      | Shift+R        | Reload the config after editing  |

<details>
<summary>Using Alt on macOS</summary>

Alt is the Option (⌥) key, but macOS terminals use it to type characters (⌥V types `√`) unless you set it to act as Meta. I recommend setting only the left Option key, so the right one still types characters like `@ [ ] { } |` that many keyboard layouts need it for.

| Terminal  | Setting                                                      |
| --------- | ------------------------------------------------------------ |
| iTerm2    | Settings → Profiles → Keys → General → Left Option key: Esc+ |
| Ghostty   | `macos-option-as-alt = left`                                 |
| kitty     | `macos_option_as_alt left`                                   |
| Alacritty | `option_as_alt = "OnlyLeft"` under `[window]`                |

Terminal.app can only set both Option keys at once (Settings → Profiles → Keyboard → Use Option as Meta key), so on a non-US layout use Ctrl+B there instead.

</details>

## Customize

| To change                           | Edit                                                  |
| ----------------------------------- | ----------------------------------------------------- |
| The default agent                   | `export AGENT=codex` in `~/.bashrc` or `~/.zshrc`     |
| A different agent per pane          | `parallel-agents`, the `send-keys` lines under Layout |
| Panes, sizes, extra windows         | `parallel-agents`, section Layout                     |
| Shortcuts                           | `~/.tmux.conf`, below the `source-file` line          |
| Status bar, window names            | `tmux.conf`, `tmux-window-name`                       |
| The `pa` alias, `wts`               | `parallel-agents.bash`                                |

## Star

Useful? Star it so others can also work faster with parallel agents.

## License

MIT, see [`LICENSE`](LICENSE).
