# =============================================================================
# Python Development Layout for Tmux
# A setup optimized for Python development with editor, REPL, and testing
# =============================================================================

# Create a new session called 'python' if it doesn't exist
if-shell 'tmux has-session -t python' 'attach-session -t python' 'new-session -s python -d'

# Create multiple windows for different aspects of Python development
new-window -n "editor" -c "#{pane_current_path}"
new-window -n "repl" -c "#{pane_current_path}"
new-window -n "tests" -c "#{pane_current_path}"
new-window -n "docs" -c "#{pane_current_path}"

# Go back to the first window and set up the layout
select-window -t 0

# Split the editor window into editor and terminal
split-window -h -c "#{pane_current_path}"
split-window -v -c "#{pane_current_path}"

# Resize panes
resize-pane -t 0 -x 60%
resize-pane -t 1 -y 50%

# Set pane titles
select-pane -t 0 -T "Python Editor"
select-pane -t 1 -T "Terminal"
select-pane -t 2 -T "File Browser"

# Focus on the editor pane
select-pane -t 0

# Optional: Start Python REPL in the REPL window
# send-keys -t 1 "python" Enter
