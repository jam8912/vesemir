# =============================================================================
# Web Development Layout for Tmux
# A setup optimized for web development with frontend, backend, and database
# =============================================================================

# Create a new session called 'web' if it doesn't exist
if-shell 'tmux has-session -t web' 'attach-session -t web' 'new-session -s web -d'

# Create multiple windows for different aspects of web development
new-window -n "frontend" -c "#{pane_current_path}"
new-window -n "backend" -c "#{pane_current_path}"
new-window -n "database" -c "#{pane_current_path}"
new-window -n "logs" -c "#{pane_current_path}"

# Go back to the first window and set up the layout
select-window -t 0

# Split the frontend window into editor and terminal
split-window -h -c "#{pane_current_path}"
split-window -v -c "#{pane_current_path}"

# Resize panes
resize-pane -t 0 -x 70%
resize-pane -t 1 -y 60%

# Set pane titles
select-pane -t 0 -T "Frontend Editor"
select-pane -t 1 -T "Frontend Terminal"
select-pane -t 2 -T "Browser/Preview"

# Focus on the editor pane
select-pane -t 0

# Optional: Start development server in terminal pane
# send-keys -t 1 "npm run dev" Enter
