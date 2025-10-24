#!/bin/bash

# =============================================================================
# Vesemir - Terminal Development Environment Installer
# =============================================================================
#
# A comprehensive installer for a modern terminal development environment
# featuring Alacritty, Tmux, Neovim, and multiple shells with complete
# configuration setup, language-specific support, and extensive customization.
#
# Usage: ./install.sh
#
# Prerequisites:
# - Git
# - Build tools (gcc, make, cmake)
# - Python 3.8+
# - Node.js 16+
#
# Supported Platforms:
# - macOS (with Homebrew)
# - Ubuntu/Debian
# - RHEL/CentOS/Fedora
# - Arch Linux
# - Windows WSL2
#
# =============================================================================

set -euo pipefail

# =============================================================================
# Configuration Constants
# =============================================================================

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly CONFIG_DIR="$SCRIPT_DIR/configs"
readonly TOOLS_DIR="$CONFIG_DIR/tools"
readonly BUILD_TIMEOUT=1800  # 30 minutes
readonly INSTALL_TIMEOUT=300  # 5 minutes

# Colors for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m' # No Color

# =============================================================================
# Logging Functions
# =============================================================================

# Log an informational message
# Usage: log_info "message"
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

# Log a success message
# Usage: log_success "message"
log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

# Log a warning message
# Usage: log_warning "message"
log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Log an error message
# Usage: log_error "message"
log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# =============================================================================
# System Detection Functions
# =============================================================================

# Detect the operating system and set the OS variable
# Sets: OS (ubuntu|rhel|arch|macos|windows|linux|unknown)
detect_os() {
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        if command -v apt-get &> /dev/null; then
            OS="ubuntu"
        elif command -v yum &> /dev/null; then
            OS="rhel"
        elif command -v pacman &> /dev/null; then
            OS="arch"
        else
            OS="linux"
        fi
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        OS="macos"
    elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
        OS="windows"
    else
        OS="unknown"
    fi
    
    log_info "Detected OS: $OS"
}

# =============================================================================
# Prerequisites Checking Functions
# =============================================================================

# Check if all required prerequisites are installed
# Exits with error code 1 if any prerequisites are missing
check_prerequisites() {
    log_info "Checking prerequisites..."
    
    local missing_deps=()
    local required_tools=("git" "make" "cmake" "python3" "node")
    
    # Check for required tools
    for tool in "${required_tools[@]}"; do
        if ! command -v "$tool" &> /dev/null; then
            missing_deps+=("$tool")
        fi
    done
    
    # Check for C compiler (gcc or clang)
    if ! command -v gcc &> /dev/null && ! command -v clang &> /dev/null; then
        missing_deps+=("gcc or clang")
    fi
    
    if [[ ${#missing_deps[@]} -ne 0 ]]; then
        log_error "Missing prerequisites: ${missing_deps[*]}"
        log_info "Please install the missing dependencies and run the script again."
        log_info "See README.md for installation instructions for your platform."
        exit 1
    fi
    
    log_success "All prerequisites found"
}

# =============================================================================
# Validation Functions
# =============================================================================

# Validate that all required scripts exist and are executable
# Exits with error code 1 if any required scripts are missing
validate_script_dependencies() {
    log_info "Validating script dependencies..."
    
    local required_scripts=(
        "$TOOLS_DIR/install_dependencies.sh"
        "$TOOLS_DIR/build_neovim.sh"
        "$TOOLS_DIR/backup_old_config.sh"
        "$TOOLS_DIR/verify_install.sh"
    )
    
    for script in "${required_scripts[@]}"; do
        if [[ ! -f "$script" ]]; then
            log_error "Required script not found: $script"
            log_error "Please ensure you're running this script from the Vesemir root directory"
            exit 1
        fi
        
        if [[ ! -x "$script" ]]; then
            log_warning "Making script executable: $script"
            chmod +x "$script"
        fi
    done
    
    log_success "All script dependencies validated"
}

# =============================================================================
# Installation Functions
# =============================================================================

# Install system dependencies for the current platform
# Calls the platform-specific dependency installation script
install_dependencies() {
    log_info "Installing system dependencies..."
    "$TOOLS_DIR/install_dependencies.sh" "$OS"
}

# Build Neovim from source
# Compiles Neovim with optimal settings for the current platform
build_neovim() {
    log_info "Building Neovim from source..."
    "$TOOLS_DIR/build_neovim.sh"
}

# Install Alacritty terminal emulator
install_alacritty() {
    log_info "Installing Alacritty..."
    
    case $OS in
        "macos")
            if command -v brew &> /dev/null; then
                brew install alacritty >/dev/null 2>&1
            else
                log_error "Homebrew not found. Please install Homebrew first."
                exit 1
            fi
            ;;
        "ubuntu")
            sudo apt update
            sudo apt install -y alacritty
            ;;
        "rhel")
            sudo yum install -y alacritty
            ;;
        "arch")
            sudo pacman -S --noconfirm alacritty
            ;;
        *)
            log_warning "Alacritty installation not automated for $OS"
            log_info "Please install Alacritty manually from https://github.com/alacritty/alacritty"
            ;;
    esac
}

# Install Tmux terminal multiplexer
install_tmux() {
    log_info "Installing Tmux..."
    
    case $OS in
        "macos")
            if command -v brew &> /dev/null; then
                brew install tmux >/dev/null 2>&1
            else
                log_error "Homebrew not found. Please install Homebrew first."
                exit 1
            fi
            ;;
        "ubuntu")
            sudo apt install -y tmux
            ;;
        "rhel")
            sudo yum install -y tmux
            ;;
        "arch")
            sudo pacman -S --noconfirm tmux
            ;;
        *)
            log_warning "Tmux installation not automated for $OS"
            log_info "Please install Tmux manually from https://github.com/tmux/tmux"
            ;;
    esac
}

# Install fonts
install_fonts() {
    log_info "Installing fonts..."
    
    case $OS in
        "macos")
            if command -v brew &> /dev/null; then
                # Install FiraCode Nerd Font
                if brew list font-fira-code-nerd-font &> /dev/null; then
                    log_info "FiraCode Nerd Font already installed"
                else
                    brew install font-fira-code-nerd-font >/dev/null 2>&1
                    if [ $? -eq 0 ]; then
                        log_success "FiraCode Nerd Font installed successfully"
                    else
                        log_warning "Failed to install FiraCode Nerd Font, will use system fallback"
                    fi
                fi
                
                # Install additional useful fonts
                for font in font-hack-nerd-font font-jetbrains-mono-nerd-font; do
                    if ! brew list "$font" &> /dev/null; then
                        brew install "$font" >/dev/null 2>&1
                        if [ $? -eq 0 ]; then
                            log_success "$font installed successfully"
                        else
                            log_warning "Failed to install $font"
                        fi
                    else
                        log_info "$font already installed"
                    fi
                done
            else
                log_error "Homebrew not found. Please install Homebrew first."
                return 1
            fi
            ;;
        "ubuntu")
            # Install fonts via apt
            sudo apt update
            sudo apt install -y fonts-firacode fonts-hack-ttf
            log_success "Fonts installed via apt"
            ;;
        "rhel")
            # Install fonts via yum
            sudo yum install -y fira-code-fonts hack-fonts
            log_success "Fonts installed via yum"
            ;;
        "arch")
            # Install fonts via pacman
            sudo pacman -S --noconfirm ttf-fira-code ttf-hack
            log_success "Fonts installed via pacman"
            ;;
        *)
            log_warning "Font installation not automated for $OS"
            log_info "Please install FiraCode Nerd Font manually from https://github.com/ryanoasis/nerd-fonts"
            ;;
    esac
}

# =============================================================================
# Configuration Management Functions
# =============================================================================

# Backup existing configurations
backup_configs() {
    log_info "Backing up existing configurations..."
    "$TOOLS_DIR/backup_old_config.sh"
}

# =============================================================================
# Configuration Deployment Functions
# =============================================================================

# Deploy all configuration files to their appropriate locations
# Creates necessary directories and copies configuration files
deploy_configs() {
    log_info "Deploying configurations..."
    
    # Create config directories
    mkdir -p ~/.config/{alacritty,tmux,nvim}
    
    # Deploy Alacritty configuration
    if [[ -d "$CONFIG_DIR/alacritty" ]]; then
        cp -r "$CONFIG_DIR/alacritty"/* ~/.config/alacritty/
        log_success "Alacritty configuration deployed"
    else
        log_error "Alacritty configuration directory not found: $CONFIG_DIR/alacritty"
        exit 1
    fi
    
    # Deploy Tmux configuration
    if [[ -d "$CONFIG_DIR/tmux" ]]; then
        cp -r "$CONFIG_DIR/tmux"/* ~/.config/tmux/
        log_success "Tmux configuration deployed"
    else
        log_error "Tmux configuration directory not found: $CONFIG_DIR/tmux"
        exit 1
    fi
    
    # Deploy Neovim configuration
    if [[ -d "$CONFIG_DIR/nvim" ]]; then
        cp -r "$CONFIG_DIR/nvim"/* ~/.config/nvim/
        log_success "Neovim configuration deployed"
    else
        log_error "Neovim configuration directory not found: $CONFIG_DIR/nvim"
        exit 1
    fi
    
    # Deploy shell configurations
    if [[ -f "$CONFIG_DIR/zsh/.zshrc" ]]; then
        cp "$CONFIG_DIR/zsh/.zshrc" ~/.zshrc
        log_success "Zsh configuration deployed"
    fi
    
    if [[ -d "$CONFIG_DIR/fish" ]]; then
        mkdir -p ~/.config/fish
        cp -r "$CONFIG_DIR/fish"/* ~/.config/fish/
        log_success "Fish configuration deployed"
    fi
    
    if [[ -f "$CONFIG_DIR/starship/starship.toml" ]]; then
        mkdir -p ~/.config/starship
        cp "$CONFIG_DIR/starship/starship.toml" ~/.config/starship/starship.toml
        log_success "Starship configuration deployed"
        # Create starship symlink for compatibility
        ln -sf ~/.config/starship/starship.toml ~/.config/starship.toml
        log_success "Starship symlink created"
    fi
}

# =============================================================================
# Verification Functions
# =============================================================================

# Verify installation
verify_installation() {
    log_info "Verifying installation..."
    "$TOOLS_DIR/verify_install.sh"
}

# =============================================================================
# Cleanup Functions
# =============================================================================

# Cleanup function
cleanup() {
    log_info "Cleaning up temporary files..."
    
    # Clean up any temporary build directories
    if [[ -d "$HOME/.local/src/neovim/build" ]]; then
        log_info "Cleaning up Neovim build directory..."
        rm -rf "$HOME/.local/src/neovim/build"
    fi
    
    # Clean up any temporary installation files with safety checks
    if [[ -d "/tmp" ]]; then
        log_info "Cleaning up temporary installation files..."
        find /tmp -maxdepth 1 -name "vesemir_*" -type d -exec rm -rf {} + 2>/dev/null || true
        find /tmp -maxdepth 1 -name "neovim_*" -type d -exec rm -rf {} + 2>/dev/null || true
    fi
}

# Rollback function
rollback() {
    log_error "Installation failed. Rolling back changes..."
    
    # Clean up any partial installations
    cleanup
    
    # Restore backed up configurations if they exist
    if [[ -d "$HOME/.config_backup" ]]; then
        log_info "Restoring backed up configurations..."
        
        # Safely remove current configurations
        [[ -d ~/.config/alacritty ]] && rm -rf ~/.config/alacritty
        [[ -d ~/.config/tmux ]] && rm -rf ~/.config/tmux
        [[ -d ~/.config/nvim ]] && rm -rf ~/.config/nvim
        [[ -f ~/.zshrc ]] && rm -f ~/.zshrc
        [[ -d ~/.config/fish ]] && rm -rf ~/.config/fish
        [[ -f ~/.config/starship.toml ]] && rm -f ~/.config/starship.toml
        
        # Restore backed up configurations
        mv "$HOME/.config_backup"/* ~/.config/ 2>/dev/null || true
        [[ -f "$HOME/.zshrc_backup" ]] && mv "$HOME/.zshrc_backup" ~/.zshrc
        [[ -d "$HOME/.config/fish_backup" ]] && mv "$HOME/.config/fish_backup" ~/.config/fish
        [[ -f "$HOME/.config/starship.toml_backup" ]] && mv "$HOME/.config/starship.toml_backup" ~/.config/starship.toml
        
        log_success "Configuration rollback completed"
    fi
    
    log_error "Rollback completed. Please check the errors above and try again."
    exit 1
}

# =============================================================================
# Installation Orchestration Functions
# =============================================================================

# Install core components
install_core_components() {
    log_info "Installing core components..."
    
    install_dependencies
    build_neovim
    install_alacritty
    install_tmux
    install_fonts
}

# =============================================================================
# Main Functions
# =============================================================================

# Display usage information
show_usage() {
    cat << EOF
Vesemir - Terminal Development Environment Installer

USAGE:
    $0 [OPTIONS]

OPTIONS:
    -h, --help      Show this help message
    -v, --version   Show version information

DESCRIPTION:
    Installs a comprehensive terminal development environment featuring:
    - Alacritty (GPU-accelerated terminal emulator)
    - Tmux (terminal multiplexer with vim-like key bindings)
    - Neovim (modern text editor with LSP and debugging)
    - Shell configurations (Zsh and Fish)
    - Starship prompt with language detection
    - Modern CLI tools (ripgrep, fd, bat, fzf, etc.)

PLATFORMS:
    - macOS (with Homebrew)
    - Ubuntu/Debian
    - RHEL/CentOS/Fedora
    - Arch Linux
    - Windows WSL2

EXAMPLES:
    $0                    # Install Vesemir
    $0 --help            # Show this help
    $0 --version         # Show version

For more information, see README.md
EOF
}

# Display version information
show_version() {
    echo "Vesemir Terminal Development Environment Installer v1.0.0"
    echo "Copyright (c) 2024 Vesemir Project"
    echo "License: MIT"
}

# Main installation function
main() {
    # Parse command line arguments
    case "${1:-}" in
        -h|--help)
            show_usage
            exit 0
            ;;
        -v|--version)
            show_version
            exit 0
            ;;
        "")
            # No arguments, proceed with installation
            ;;
        *)
            log_error "Unknown option: $1"
            show_usage
            exit 1
            ;;
    esac
    
    log_info "Starting Vesemir Terminal Development Environment installation..."
    
    # Set up error handling
    trap rollback ERR
    
    detect_os
    validate_script_dependencies
    install_core_components
    check_prerequisites
    backup_configs
    deploy_configs
    verify_installation
    
    # Clear error trap on success
    trap - ERR
    
    # Final cleanup
    cleanup
    
    log_success "Installation completed successfully!"
    echo
    log_info "You can now start your development environment with:"
    log_info "  tmux new-session -d -s dev"
    log_info "  tmux attach-session -t dev"
    log_info "  nvim"
    echo
    log_info "For more information, see README.md"
}

# Run main function
main "$@"