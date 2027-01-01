#!/usr/bin/env bash
set -u

if [[ "${1:-}" == "--run" ]]; then
    tmux set-option -p -t "$TMUX_PANE" @yazi_float 1
    exec yazi
fi

cur_id=$(tmux display-message -p '#{pane_id}')
cur_flag=$(tmux display-message -p '#{pane_floating_flag}')
cur_mark=$(tmux display-message -p '#{@yazi_float}')
win=$(tmux display-message -p '#{window_id}')

# 焦點已在 yazi 浮窗 -> 關掉它
if [[ "$cur_flag" == "1" && "$cur_mark" == "1" ]]; then
    tmux kill-pane -t "$cur_id"
    exit 0
fi

# 同一個 window 已存在 yazi 浮窗 -> 聚焦它
existing=$(tmux list-panes -t "$win" -F '#{pane_id} #{@yazi_float}' | awk '$2 == 1 {print $1; exit}')
if [[ -n "$existing" ]]; then
    tmux select-pane -t "$existing"
else
    tmux new-pane -x 80% -y 80% -X 10% -Y 10% -T yazi-float \
        -c "#{pane_current_path}" "$0" --run
fi
