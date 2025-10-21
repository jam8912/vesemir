# =============================================================================
# Development Layout for Tmux
# A common development setup with editor, terminal, and file browser
# =============================================================================

# Create a new session called 'dev' if it doesn't exist
if-shell 'tmux has-session -t dev' 'attach-session -t dev' 'new-session -s dev -d'

# Split the window into three panes
split-window -h -c "#{pane_current_path}"
split-window -v -c "#{pane_current_path}"

# Resize panes to useful proportions
resize-pane -t 0 -x 60%
resize-pane -t 1 -y 50%

# Set pane titles
select-pane -t 0 -T "Editor"
select-pane -t 1 -T "Terminal"
select-pane -t 2 -T "File Browser"

# Focus on the editor pane
select-pane -t 0

# Optional: Start nvim in the editor pane
# send-keys -t 0 "nvim" Enter
