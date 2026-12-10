# Sourced by overview.tape before recording: a throwaway repo, and a separate
# tmux server with the key captions from keys.conf. The agents create the
# worktrees themselves, following the repo's CLAUDE.md.
# The first time, start claude once in /tmp/pa-demo/todo-app and trust the
# folder (or record once and accept it), so the prompt stays out of the video.

DEMO="$PWD/demos"

rm -rf /tmp/pa-demo
mkdir -p /tmp/pa-demo/todo-app /tmp/pa-demo/tmux /tmp/pa-demo/zdot

# VHS starts zsh without ~/.zshrc. This config loads it (for pa, wts and the
# agent CLIs), then sets a short prompt without the username. Every shell in the
# demo uses it, including the tmux panes.
cat > /tmp/pa-demo/zdot/.zshrc <<'EOF'
source ~/.zshrc
PROMPT='%F{blue}%1~%f %F{magenta}$%f '
# The opening screen: a dim hint above the prompt. The video ends on it too.
intro() { clear; printf '\033[38;2;74;85;96m# pa: open two AI agents and a shell for this repo\033[0m\n\n'; }
# wts shows its caption first, like the tmux shortcuts
functions[_wts]=$functions[wts]
wts() { tmux caption "wts" "jump to a worktree"; _wts "$@"; }
EOF
export ZDOTDIR=/tmp/pa-demo/zdot
source "$ZDOTDIR/.zshrc"

cd /tmp/pa-demo/todo-app || return

git init -q -b main
cat > todo.py <<'EOF'
def add_task(tasks, title):
    tasks.append({"title": title, "done": False})
    return tasks
EOF
echo '.worktrees/' > .gitignore
cat > CLAUDE.md <<'MD'
- Put each new git worktree in .worktrees/<name>, on a branch with the same name.
- Run git from the repo root and pass paths; don't cd into the worktree first.
- Write tests with unittest, in test_*.py files.
- Only edit files: don't run tests or commit.
MD
# Auto mode: the agents run safe commands and edit files without asking each time
mkdir .claude
echo '{ "permissions": { "defaultMode": "auto" } }' > .claude/settings.json
git add .
git commit -qm 'Add todo app'

cp "$DEMO/caption.sh" /tmp/pa-demo/caption.sh
export TMUX_TMPDIR=/tmp/pa-demo/tmux
tmux new-session -d -s keeper
tmux source-file "$DEMO/keys.conf"
intro
