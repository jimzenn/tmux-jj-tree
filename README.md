# Tmux Jujutsu Tree

A tmux plugin that displays a persistent bottom panel inside a tmux pane if the pane's current directory is in a jujutsu (jj) repository.

## Installation

### With Tmux Plugin Manager (TPM)

1.  Add the plugin to your `~/.tmux.conf`:

    ```
    set -g @plugin 'jimzenn/tmux-jj-tree'
    ```

2.  Install the plugin by pressing `prefix + I`.

## Configuration

Add the following to your shell's configuration file (e.g., `~/.bashrc`, `~/.zshrc`):

```
source ~/.tmux/plugins/tmux-jj-tree/scripts/jujutsu_prompt.sh
```

## Usage

The bottom panel will be displayed automatically when you navigate to a directory that is part of a jujutsu repository.
