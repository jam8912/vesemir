# Tmux Configuration Guide

## Overview

The Vesemir tmux configuration provides a modern, developer-focused terminal multiplexer setup with vim-like key bindings and extensive customization options.

## Key Features

- **Vim-like key bindings** for navigation and editing
- **Session persistence** with automatic restoration
- **Modern status bar** with git integration and system information
- **Plugin support** via TPM (Tmux Plugin Manager)
- **Layout templates** for common development tasks

## Key Bindings

### Basic Navigation
- `Ctrl-a` - Prefix key (instead of default Ctrl-b)
- `Ctrl-a r` - Reload configuration
- `Ctrl-a d` - Detach from session

### Window Management
- `Ctrl-a c` - Create new window
- `Ctrl-a n` - Next window
- `Ctrl-a p` - Previous window
- `Ctrl-a ,` - Rename window
- `Alt-1` to `Alt-9` - Switch to window by number

### Pane Management
- `Ctrl-a |` - Split window vertically
- `Ctrl-a -` - Split window horizontally
- `Ctrl-a h/j/k/l` - Navigate panes (vim-like)
- `Ctrl-a H/J/K/L` - Resize panes
- `Ctrl-a Alt-arrow` - Navigate panes
- `Ctrl-a Ctrl-arrow` - Resize panes

### Copy Mode
- `Ctrl-a Enter` - Enter copy mode
- `v` - Start selection
- `y` - Copy selection to clipboard
- `r` - Rectangle selection toggle
- `Escape` - Exit copy mode

## Layouts

### Development Layout (`dev.tmux`)
- 3-pane setup: Editor, Terminal, File Browser
- Optimized for general development work

### Web Development Layout (`web.tmux`)
- Multiple windows for frontend, backend, database, logs
- 3-pane frontend window with editor, terminal, and browser preview

### Python Development Layout (`python.tmux`)
- Windows for editor, REPL, tests, and documentation
- Optimized for Python development workflow

## Plugins

The configuration includes several useful plugins:

- **tmux-sensible** - Sensible defaults
- **tmux-resurrect** - Session persistence
- **tmux-continuum** - Automatic saving
- **tmux-yank** - System clipboard integration
- **tmux-open** - Open files in external applications
- **tmux-copycat** - Enhanced search functionality
- **tmux-sessionist** - Session management
- **tmux-battery** - Battery status
- **tmux-cpu** - CPU usage
- **tmux-prefix-highlight** - Visual feedback

## Status Bar

The status bar displays:
- Session name
- Window list with numbers
- Git branch and status
- System information (CPU, battery)
- Date and time
- Hostname

## Customization

### Changing Themes
Edit the color settings in `configs/tmux/tmux.conf`:

```bash
# Status bar colors
set -g status-style 'bg=#1e1e1e,fg=#bbbbbb'
setw -g window-status-style 'fg=#bbbbbb,bg=#1e1e1e'
```

### Adding Custom Key Bindings
Add key bindings to the configuration:

```bash
# Custom key binding
bind <key> <command>
```

### Creating Custom Layouts
Create new layout files in `configs/tmux/layouts/`:

```bash
# Example: custom.tmux
new-session -s custom
split-window -h
split-window -v
# ... more layout commands
```

## Usage

### Starting a Session
```bash
# Start new session
tmux new-session -s mysession

# Start with layout
tmux source-file ~/.config/tmux/layouts/dev.tmux
```

### Attaching to Session
```bash
# List sessions
tmux list-sessions

# Attach to session
tmux attach-session -t mysession
```

### Using Layouts
```bash
# Load development layout
tmux source-file ~/.config/tmux/layouts/dev.tmux

# Load web development layout
tmux source-file ~/.config/tmux/layouts/web.tmux
```

## Troubleshooting

### Common Issues

1. **Plugins not loading**
   - Ensure TPM is installed: `git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm`
   - Press `Ctrl-a I` to install plugins

2. **Key bindings not working**
   - Check if the prefix key is set correctly
   - Reload configuration: `Ctrl-a r`

3. **Status bar not displaying**
   - Verify status bar is enabled
   - Check color settings

### Debug Mode
Enable debug mode to troubleshoot issues:

```bash
# Start tmux with debug output
tmux -vvv new-session
```

## Integration

The tmux configuration integrates seamlessly with:
- **Alacritty** terminal emulator
- **Neovim** editor
- **Zsh/Fish** shells
- **Starship** prompt

## Further Reading

- [Tmux Manual](https://man.openbsd.org/tmux)
- [TPM Documentation](https://github.com/tmux-plugins/tpm)
- [Tmux Plugin List](https://github.com/tmux-plugins/list)
