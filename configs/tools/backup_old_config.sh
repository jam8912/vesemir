#!/bin/bash

# Vesemir - Backup Old Configuration
# This script backs up existing configurations before installing Vesemir

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Backup Neovim configuration
backup_neovim_config() {
    log_info "Backing up Neovim configuration..."
    
    local nvim_config="$HOME/.config/nvim"
    local backup_dir="$HOME/.config_backup"
    
    if [[ -d "$nvim_config" ]]; then
        mkdir -p "$backup_dir"
        cp -r "$nvim_config" "$backup_dir/"
        log_success "Neovim configuration backed up to $backup_dir/nvim"
    else
        log_info "No existing Neovim configuration found"
    fi
}

# Backup Alacritty configuration
backup_alacritty_config() {
    log_info "Backing up Alacritty configuration..."
    
    local alacritty_config="$HOME/.config/alacritty"
    local backup_dir="$HOME/.config_backup"
    
    if [[ -d "$alacritty_config" ]]; then
        mkdir -p "$backup_dir"
        cp -r "$alacritty_config" "$backup_dir/"
        log_success "Alacritty configuration backed up to $backup_dir/alacritty"
    else
        log_info "No existing Alacritty configuration found"
    fi
}

# Backup Tmux configuration
backup_tmux_config() {
    log_info "Backing up Tmux configuration..."
    
    local tmux_config="$HOME/.config/tmux"
    local backup_dir="$HOME/.config_backup"
    
    if [[ -d "$tmux_config" ]]; then
        mkdir -p "$backup_dir"
        cp -r "$tmux_config" "$backup_dir/"
        log_success "Tmux configuration backed up to $backup_dir/tmux"
    else
        log_info "No existing Tmux configuration found"
    fi
}

# Backup shell configurations
backup_shell_configs() {
    log_info "Backing up shell configurations..."
    
    local backup_dir="$HOME/.config_backup"
    mkdir -p "$backup_dir"
    
    # Backup Zsh configuration
    if [[ -f "$HOME/.zshrc" ]]; then
        cp "$HOME/.zshrc" "$backup_dir/.zshrc_backup"
        log_success "Zsh configuration backed up"
    fi
    
    # Backup Fish configuration
    if [[ -d "$HOME/.config/fish" ]]; then
        cp -r "$HOME/.config/fish" "$backup_dir/fish_backup"
        log_success "Fish configuration backed up"
    fi
    
    # Backup Starship configuration
    if [[ -f "$HOME/.config/starship.toml" ]]; then
        cp "$HOME/.config/starship.toml" "$backup_dir/starship.toml_backup"
        log_success "Starship configuration backed up"
    fi
}

# Main backup function
main() {
    echo "=========================================="
    echo "  Vesemir - Backup Old Configuration"
    echo "=========================================="
    echo
    
    backup_neovim_config
    backup_alacritty_config
    backup_tmux_config
    backup_shell_configs
    
    log_success "🎉 Configuration backup completed!"
    echo
    echo "All existing configurations have been backed up to:"
    echo "- $HOME/.config_backup/"
    echo
    echo "You can restore them later if needed."
}

# Run main function
main "$@"ln -sf ~/.config/starship/starship.toml ~/.config/starship.toml
