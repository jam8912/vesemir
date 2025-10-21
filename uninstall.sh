#!/bin/bash

# Vesemir - Uninstallation Script
# This script completely removes the Vesemir terminal development environment

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
INSTALL_DIR="$HOME/.config/nvim"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$REPO_DIR/configs"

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

# Confirmation prompt
confirm_uninstall() {
    echo "=========================================="
    echo "  Vesemir - Uninstallation"
    echo "=========================================="
    echo
    log_warning "This will completely remove your Vesemir terminal development environment!"
    echo
    echo "The following will be removed:"
    echo "- Neovim configuration and plugins"
    echo "- Alacritty configuration"
    echo "- Tmux configuration and plugins"
    echo "- Shell configurations (Zsh/Fish)"
    echo "- Starship configuration"
    echo "- All caches and temporary files"
    echo
    read -p "Are you sure you want to continue? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        log_info "Uninstallation cancelled"
        exit 0
    fi
}

# Check if config is our symlink
is_our_config() {
    if [[ -L "$INSTALL_DIR" ]]; then
        local target=$(readlink "$INSTALL_DIR")
        if [[ "$target" == "$CONFIG_DIR/nvim" ]]; then
            return 0
        fi
    fi
    return 1
}

# Remove Neovim configuration
remove_config() {
    log_info "Removing Neovim configuration..."
    
    if [[ -d "$INSTALL_DIR" ]]; then
        if is_our_config; then
            log_info "Removing symlinked configuration..."
            rm "$INSTALL_DIR"
            log_success "Configuration symlink removed"
        else
            log_warning "Configuration directory exists but is not our symlink"
            log_warning "Skipping removal to avoid data loss"
            log_info "If you want to remove it manually: rm -rf $INSTALL_DIR"
        fi
    else
        log_info "No Neovim configuration found at $INSTALL_DIR"
    fi
}

# Remove Alacritty configuration
remove_alacritty_config() {
    log_info "Removing Alacritty configuration..."
    
    local alacritty_dir="$HOME/.config/alacritty"
    if [[ -d "$alacritty_dir" ]]; then
        rm -rf "$alacritty_dir"
        log_success "Alacritty configuration removed"
    else
        log_info "No Alacritty configuration found"
    fi
}

# Remove Tmux configuration
remove_tmux_config() {
    log_info "Removing Tmux configuration..."
    
    local tmux_dir="$HOME/.config/tmux"
    if [[ -d "$tmux_dir" ]]; then
        rm -rf "$tmux_dir"
        log_success "Tmux configuration removed"
    else
        log_info "No Tmux configuration found"
    fi
}

# Remove shell configurations
remove_shell_configs() {
    log_info "Removing shell configurations..."
    
    # Remove Zsh config
    if [[ -f "$HOME/.zshrc" ]]; then
        rm "$HOME/.zshrc"
        log_success "Zsh configuration removed"
    fi
    
    # Remove Fish config
    local fish_dir="$HOME/.config/fish"
    if [[ -d "$fish_dir" ]]; then
        rm -rf "$fish_dir"
        log_success "Fish configuration removed"
    fi
    
    # Remove Starship config
    if [[ -f "$HOME/.config/starship.toml" ]]; then
        rm "$HOME/.config/starship.toml"
        log_success "Starship configuration removed"
    fi
}

# Remove Lazy.nvim cache
remove_lazy_cache() {
    log_info "Removing Lazy.nvim cache..."
    
    local lazy_cache="$HOME/.cache/nvim"
    if [[ -d "$lazy_cache" ]]; then
        rm -rf "$lazy_cache"
        log_success "Lazy.nvim cache removed"
    else
        log_info "No Lazy.nvim cache found"
    fi
}

# Remove Lazy.nvim data
remove_lazy_data() {
    log_info "Removing Lazy.nvim data..."
    
    local lazy_data="$HOME/.local/share/nvim"
    if [[ -d "$lazy_data" ]]; then
        rm -rf "$lazy_data"
        log_success "Lazy.nvim data removed"
    else
        log_info "No Lazy.nvim data found"
    fi
}

# Remove state files
remove_state_files() {
    log_info "Removing Neovim state files..."
    
    local state_dir="$HOME/.local/state/nvim"
    if [[ -d "$state_dir" ]]; then
        rm -rf "$state_dir"
        log_success "Neovim state files removed"
    else
        log_info "No Neovim state files found"
    fi
}

# Show completion message
show_completion_message() {
    echo
    log_success "🎉 Vesemir uninstallation completed!"
    echo
    echo "The following have been removed:"
    echo "- Neovim configuration and plugins"
    echo "- Alacritty configuration"
    echo "- Tmux configuration and plugins"
    echo "- Shell configurations (Zsh/Fish)"
    echo "- Starship configuration"
    echo "- All caches and temporary files"
    echo
    echo "Your system is now clean of the Vesemir terminal development environment."
    echo "You can safely delete this repository folder if desired."
    echo
    echo "Thank you for using Vesemir! 👋"
}

# Main uninstallation function
main() {
    confirm_uninstall
    remove_config
    remove_alacritty_config
    remove_tmux_config
    remove_shell_configs
    remove_lazy_cache
    remove_lazy_data
    remove_state_files
    show_completion_message
}

# Run main function
main "$@"