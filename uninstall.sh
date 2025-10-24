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

# Parse command line arguments
COMPLETE_REMOVAL=false
HELP=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --complete)
            COMPLETE_REMOVAL=true
            shift
            ;;
        --help|-h)
            HELP=true
            shift
            ;;
        *)
            echo "Unknown option: $1"
            echo "Use --help for usage information"
            exit 1
            ;;
    esac
done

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

# Show help information
show_help() {
    echo "Vesemir Uninstallation Script"
    echo
    echo "Usage: $0 [OPTIONS]"
    echo
    echo "Options:"
    echo "  --complete    Perform complete removal including Homebrew packages,"
    echo "                source code, and build artifacts"
    echo "  --help, -h    Show this help message"
    echo
    echo "Default behavior:"
    echo "  Removes only configuration files and cache directories"
    echo "  Use --complete for a thorough cleanup that removes everything"
    echo
    echo "Examples:"
    echo "  $0              # Remove only configs and caches"
    echo "  $0 --complete   # Remove everything including Homebrew packages"
}

# Confirmation prompt
confirm_uninstall() {
    echo "=========================================="
    echo "  Vesemir - Uninstallation"
    echo "=========================================="
    echo
    
    if [[ "$COMPLETE_REMOVAL" == "true" ]]; then
        log_warning "This will COMPLETELY remove your Vesemir terminal development environment!"
        echo
        echo "The following will be removed:"
        echo "- Neovim configuration and plugins"
        echo "- Alacritty configuration"
        echo "- Tmux configuration and plugins"
        echo "- Shell configurations (Zsh/Fish)"
        echo "- Starship configuration"
        echo "- All caches and temporary files"
        echo "- Homebrew packages (cmake, git, node, python, etc.)"
        echo "- Neovim source code and build artifacts"
        echo "- Backup directories"
        echo
        log_warning "This will uninstall system packages that may be used by other applications!"
    else
        log_warning "This will remove your Vesemir terminal development environment!"
        echo
        echo "The following will be removed:"
        echo "- Neovim configuration and plugins"
        echo "- Alacritty configuration"
        echo "- Tmux configuration and plugins"
        echo "- Shell configurations (Zsh/Fish)"
        echo "- Starship configuration"
        echo "- All caches and temporary files"
        echo
        log_info "Use --complete flag to also remove Homebrew packages and source code"
    fi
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

# Remove Homebrew packages (only with --complete flag)
remove_homebrew_packages() {
    if [[ "$COMPLETE_REMOVAL" != "true" ]]; then
        return 0
    fi
    
    log_info "Removing Homebrew packages..."
    
    # Check if Homebrew is installed
    if ! command -v brew &> /dev/null; then
        log_info "Homebrew not found, skipping package removal"
        return 0
    fi
    
    # Check if Homebrew is working properly
    if ! timeout 10s brew --version &> /dev/null; then
        log_warning "Homebrew appears to be broken or unresponsive, skipping package removal"
        return 0
    fi
    
    local packages=(
        "cmake" "gettext" "libtool" "autoconf" "automake" "pkg-config"
        "unzip" "curl" "git" "ninja" "python" "node" "ripgrep" "fd"
        "bat" "fzf" "tree" "wget" "coreutils" "fish" "starship"
        "alacritty" "tmux" "neovim"
        "font-fira-code-nerd-font" "font-hack-nerd-font" "font-jetbrains-mono-nerd-font"
    )
    
    # Special handling for Starship to avoid the common issue
    log_info "Checking for Starship installation..."
    if command -v starship &> /dev/null; then
        log_info "Starship found, will attempt removal"
    else
        log_info "Starship not found in PATH, checking Homebrew installation"
    fi
    
    local removed_packages=()
    local failed_packages=()
    local max_attempts=3
    local attempt=0
    
    local total_packages=${#packages[@]}
    local current_package=0
    
    for package in "${packages[@]}"; do
        current_package=$((current_package + 1))
        attempt=0
        log_info "Processing package $current_package/$total_packages: $package"
        # Use a more robust check that doesn't fail on missing packages
        if timeout 10s brew list "$package" &> /dev/null 2>&1; then
            log_info "Removing $package..."
            
            # Retry mechanism for problematic packages
            while [[ $attempt -lt $max_attempts ]]; do
                attempt=$((attempt + 1))
                log_info "Attempt $attempt/$max_attempts for $package"
                
                # Temporarily disable set -e for this command
                set +e
                # Use a more aggressive timeout and force flag for problematic packages
                local uninstall_cmd="brew uninstall --ignore-dependencies"
                if [[ "$package" == "starship" ]]; then
                    # Special handling for Starship which can get stuck
                    uninstall_cmd="brew uninstall --force --ignore-dependencies"
                fi
                
                if timeout 30s $uninstall_cmd "$package" &> /dev/null; then
                    removed_packages+=("$package")
                    log_success "Successfully removed $package"
                    break
                else
                    if [[ $attempt -eq $max_attempts ]]; then
                        failed_packages+=("$package")
                        log_warning "Failed to remove $package after $max_attempts attempts"
                    else
                        log_warning "Attempt $attempt failed for $package, retrying..."
                        sleep 2
                    fi
                fi
                set -e
            done
        else
            log_info "Package $package not installed, skipping"
        fi
    done
    
    if [[ ${#removed_packages[@]} -gt 0 ]]; then
        log_success "Removed Homebrew packages: ${removed_packages[*]}"
    fi
    
    if [[ ${#failed_packages[@]} -gt 0 ]]; then
        log_warning "Failed to remove packages: ${failed_packages[*]}"
        log_info "These packages may have dependencies or may not be installed"
    fi
}

# Remove build artifacts and source code (only with --complete flag)
remove_build_artifacts() {
    if [[ "$COMPLETE_REMOVAL" != "true" ]]; then
        return 0
    fi
    
    log_info "Removing build artifacts and source code..."
    
    # Remove Neovim source directory
    if [[ -d "$HOME/.local/src/neovim" ]]; then
        rm -rf "$HOME/.local/src/neovim"
        log_success "Neovim source directory removed"
    else
        log_info "No Neovim source directory found"
    fi
    
    # Remove custom-built Neovim binary
    if [[ -f "$HOME/.local/bin/nvim" ]]; then
        rm -f "$HOME/.local/bin/nvim"
        log_success "Custom Neovim binary removed"
    else
        log_info "No custom Neovim binary found"
    fi
}

# Remove backup directories (only with --complete flag)
remove_backup_directories() {
    if [[ "$COMPLETE_REMOVAL" != "true" ]]; then
        return 0
    fi
    
    log_info "Removing backup directories..."
    
    # Remove Neovim backup directories
    local backup_dirs=($(find "$HOME/.config" -name "nvim.backup.*" -type d 2>/dev/null || true))
    if [[ ${#backup_dirs[@]} -gt 0 ]]; then
        for backup_dir in "${backup_dirs[@]}"; do
            rm -rf "$backup_dir"
            log_success "Removed backup directory: $(basename "$backup_dir")"
        done
    else
        log_info "No backup directories found"
    fi
    
    # Remove Starship configuration directory
    if [[ -d "$HOME/.config/starship" ]]; then
        rm -rf "$HOME/.config/starship"
        log_success "Starship configuration directory removed"
    else
        log_info "No Starship configuration directory found"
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
    
    if [[ "$COMPLETE_REMOVAL" == "true" ]]; then
        echo "- Homebrew packages (cmake, git, node, python, etc.)"
        echo "- Neovim source code and build artifacts"
        echo "- Backup directories"
        echo
        log_success "Complete removal performed - system is fully clean!"
    else
        echo
        log_info "Use --complete flag for thorough cleanup including Homebrew packages"
    fi
    
    echo
    echo "Your system is now clean of the Vesemir terminal development environment."
    echo "You can safely delete this repository folder if desired."
    echo
    echo "Thank you for using Vesemir! 👋"
}

# Main uninstallation function
main() {
    # Show help if requested
    if [[ "$HELP" == "true" ]]; then
        show_help
        exit 0
    fi
    
    confirm_uninstall
    remove_config
    remove_alacritty_config
    remove_tmux_config
    remove_shell_configs
    remove_lazy_cache
    remove_lazy_data
    remove_state_files
    remove_homebrew_packages
    remove_build_artifacts
    remove_backup_directories
    show_completion_message
}

# Run main function
main "$@"