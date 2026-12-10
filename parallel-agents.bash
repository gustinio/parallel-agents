# Source from ~/.bashrc. wts is a function because a script cannot change the folder of its shell.

alias pa='parallel-agents'

wts() {
    local target
    target=$(git worktree list --porcelain |
        sed -n 's/^worktree //p' |
        fzf --prompt='Worktree: ') || return
    [ -n "$target" ] && cd -- "$target"
}
