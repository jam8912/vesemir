# =============================================================================
# Vesemir Fish Configuration
# A modern, developer-focused Fish shell setup
# =============================================================================

# =============================================================================
# General Settings
# =============================================================================

# Enable colors
set -g fish_color_normal normal
set -g fish_color_command blue
set -g fish_color_quote yellow
set -g fish_color_redirection cyan
set -g fish_color_end green
set -g fish_color_error red
set -g fish_color_param normal
set -g fish_color_comment brblack
set -g fish_color_match --background=brblue
set -g fish_color_selection white --bold --background=brblack
set -g fish_color_search_match bryellow --background=brblack
set -g fish_color_history_current --bold
set -g fish_color_operator cyan
set -g fish_color_escape cyan
set -g fish_color_cwd green
set -g fish_color_cwd_root red
set -g fish_color_valid_path --underline
set -g fish_color_autosuggestion brblack
set -g fish_color_user brgreen
set -g fish_color_host normal
set -g fish_color_cancel -r
set -g fish_pager_color_completion normal
set -g fish_pager_color_description B3A06D yellow
set -g fish_pager_color_prefix white --bold --underline
set -g fish_pager_color_progress brwhite --background=cyan

# =============================================================================
# Environment Variables
# =============================================================================

# Editor
set -gx EDITOR nvim
set -gx VISUAL nvim

# Path
set -gx PATH $HOME/.local/bin $PATH
set -gx PATH $HOME/.cargo/bin $PATH
set -gx PATH $HOME/.go/bin $PATH

# Language settings
set -gx LANG en_US.UTF-8
set -gx LC_ALL en_US.UTF-8

# History
set -gx HISTSIZE 10000
set -gx SAVEHIST 10000

# =============================================================================
# Aliases
# =============================================================================

# General aliases
alias ll 'ls -alF'
alias la 'ls -A'
alias l 'ls -CF'
alias .. 'cd ..'
alias ... 'cd ../..'
alias .... 'cd ../../..'
alias ..... 'cd ../../../..'

# Modern alternatives
alias ls 'eza --icons --color=auto'
alias cat 'bat --style=auto'
alias grep 'rg --color=auto'
alias find 'fd'
alias ps 'procs'

# Git aliases
alias g 'git'
alias ga 'git add'
alias gaa 'git add --all'
alias gb 'git branch'
alias gc 'git commit'
alias gcm 'git commit -m'
alias gco 'git checkout'
alias gd 'git diff'
alias gf 'git fetch'
alias gl 'git log --oneline'
alias gp 'git push'
alias gpl 'git pull'
alias gs 'git status'
alias gst 'git stash'
alias gstp 'git stash pop'

# Tmux aliases
alias t 'tmux'
alias ta 'tmux attach'
alias tls 'tmux list-sessions'
alias tns 'tmux new-session'
alias tks 'tmux kill-session'

# Neovim aliases
alias v 'nvim'
alias vi 'nvim'
alias vim 'nvim'

# Development aliases
alias py 'python3'
alias pip 'pip3'
alias node 'nodejs'
alias serve 'python3 -m http.server'

# System aliases
alias df 'df -h'
alias du 'du -h'
alias free 'free -h'
alias ps 'ps aux'
alias top 'htop'

# =============================================================================
# Functions
# =============================================================================

# Create a new directory and enter it
function mkcd
    mkdir -p $argv[1] && cd $argv[1]
end

# Extract various archive formats
function extract
    if test -f $argv[1]
        switch $argv[1]
            case '*.tar.bz2'
                tar xjf $argv[1]
            case '*.tar.gz'
                tar xzf $argv[1]
            case '*.bz2'
                bunzip2 $argv[1]
            case '*.rar'
                unrar e $argv[1]
            case '*.gz'
                gunzip $argv[1]
            case '*.tar'
                tar xf $argv[1]
            case '*.tbz2'
                tar xjf $argv[1]
            case '*.tgz'
                tar xzf $argv[1]
            case '*.zip'
                unzip $argv[1]
            case '*.Z'
                uncompress $argv[1]
            case '*.7z'
                7z x $argv[1]
            case '*'
                echo "'$argv[1]' cannot be extracted via extract()"
        end
    else
        echo "'$argv[1]' is not a valid file"
    end
end

# Find and kill a process
function fkill
    set pid (ps -ef | sed 1d | fzf -m | awk '{print $2}')
    if test "x$pid" != "x"
        echo $pid | xargs kill -$argv[1]
    end
end

# Git log with graph
function glg
    git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit
end

# Quick file search
function ff
    find . -type f -name "*$argv[1]*"
end

# Quick directory search
function fd
    find . -type d -name "*$argv[1]*"
end

# =============================================================================
# FZF Integration
# =============================================================================

# FZF key bindings and fuzzy completion
if command -v fzf >/dev/null 2>&1
    # FZF options
    set -gx FZF_DEFAULT_OPTS '--height 40% --layout=reverse --border'
    set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
    set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
    set -gx FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'
end

# =============================================================================
# Development Environment
# =============================================================================

# Node.js
if command -v nvm >/dev/null 2>&1
    set -gx NVM_DIR $HOME/.nvm
    if test -s $NVM_DIR/nvm.sh
        source $NVM_DIR/nvm.sh
    end
    if test -s $NVM_DIR/bash_completion
        source $NVM_DIR/bash_completion
    end
end

# Python
if command -v pyenv >/dev/null 2>&1
    set -gx PYENV_ROOT $HOME/.pyenv
    set -gx PATH $PYENV_ROOT/bin $PATH
    pyenv init - | source
end

# Rust
if test -f $HOME/.cargo/env
    source $HOME/.cargo/env
end

# Go
set -gx GOPATH $HOME/go
set -gx PATH $GOPATH/bin $PATH

# =============================================================================
# Welcome Message
# =============================================================================

# Display welcome message
echo "🚀 Vesemir Development Environment loaded!"
echo "💡 Use 't' for tmux, 'v' for nvim, 'g' for git shortcuts"
echo "🔍 Use 'fkill' to find and kill processes, 'extract' for archives"
