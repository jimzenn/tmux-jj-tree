#!/bin/bash

# This script sets up the PROMPT_COMMAND to display the jujutsu panel.

_update_jujutsu_panel() {
  "$(dirname "$0")/display_panel.sh"
}

PROMPT_COMMAND="_update_jujutsu_panel;$PROMPT_COMMAND"
