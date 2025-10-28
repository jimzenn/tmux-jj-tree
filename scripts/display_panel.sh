#!/bin/bash

# This script is responsible for displaying the panel.

PANE_PATH=$(tmux display-message -p '#{pane_current_path}')

if [ -z "$PANE_PATH" ]; then
  exit 0
fi

if "$(dirname "$0")/is_jj_repo.sh" "$PANE_PATH"; then
  # Check if the panel is already displayed
  if ! tmux lsp -F '#{pane_current_command}' | grep -q "jj status"; then
    tmux split-window -d -l 1 "jj status"
  fi
else
  # Check if the panel is displayed
  if tmux lsp -F '#{pane_current_command}' | grep -q "jj status"; then
    # a bit of a hack to kill the pane
    tmux send-keys -t "{bottom-pane}" "exit" C-m
  fi
fi
