#!/bin/bash

# Vesemir - Update Script
# This script updates Vesemir and all components to their latest versions

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.config/nvim"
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

# Update repository
update_repo() {
    log_info "Updating repository..."
    
    if [[ -d ".git" ]]; then
        git pull origin main
        log_success "Repository updated"
    else
        log_warning "Not a git repository, skipping repository update"
    fi
}

# Update Neovim
update_neovim() {
    log_info "Updating Neovim..."
    
    if [[ -f "$REPO_DIR/configs/tools/build_neovim.sh" ]]; then
        bash "$REPO_DIR/configs/tools/build_neovim.sh" --update
        log_success "Neovim updated"
    else
        log_warning "Build script not found, skipping Neovim update"
        log_info "Please update Neovim manually if needed"
    fi
}

# Update plugins
update_plugins() {
    log_info "Updating Neovim plugins..."
    
    if is_our_config; then
        # Update Lazy.nvim and all plugins
        if command -v nvim &> /dev/null; then
            nvim --headless "+Lazy! sync" +qa
            log_success "Plugins updated"
        else
            log_warning "Neovim not found, skipping plugin update"
        fi
    else
        log_warning "Configuration is not our symlink, skipping plugin update"
        log_info "Please ensure the configuration is properly installed"
    fi
}

# Clean old plugin data
clean_plugin_data() {
    log_info "Cleaning old plugin data..."
    
    local lazy_cache="$HOME/.cache/nvim"
    if [[ -d "$lazy_cache" ]]; then
        # Remove old plugin caches but keep Lazy.nvim
        find "$lazy_cache" -maxdepth 1 -type d ! -name "lazy" -exec rm -rf {} + 2>/dev/null || true
        log_success "Old plugin caches cleaned"
    fi
}

# Verify installation
verify_update() {
    log_info "Verifying update..."
    
    if [[ -f "$REPO_DIR/configs/tools/verify_install.sh" ]]; then
        bash "$REPO_DIR/configs/tools/verify_install.sh"
    else
        # Basic verification
        if command -v nvim &> /dev/null; then
            local nvim_version=$(nvim --version | head -n1 | cut -d' ' -f2)
            log_success "Neovim version: $nvim_version"
        else
            log_warning "Neovim not found in PATH"
        fi
    fi
}

# Show update summary
show_update_summary() {
    echo
    log_success "🎉 Vesemir update completed successfully!"
    echo
    echo "Updated components:"
    echo "- Repository (if git repository)"
    echo "- Neovim (if build script available)"
    echo "- All plugins via Lazy.nvim"
    echo "- Cleaned old plugin caches"
    echo
    echo "You can now launch your development environment with:"
    echo "  tmux new-session -d -s dev"
    echo "  tmux attach-session -t dev"
    echo "  nvim"
    echo
    echo "To check for any issues, run: nvim --checkhealth"
}

# Main update function
main() {
    echo "=========================================="
    echo "  Vesemir - Update"
    echo "=========================================="
    echo
    
    # Change to repository directory
    cd "$REPO_DIR"
    
    update_repo
    update_neovim
    update_plugins
    clean_plugin_data
    verify_update
    show_update_summary
}

# Run main function
main "$@"