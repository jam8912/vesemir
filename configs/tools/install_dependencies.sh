#!/bin/bash

# Vesemir - Install Dependencies
# This script installs system dependencies for the Vesemir terminal development environment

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

# Install dependencies for Ubuntu/Debian
install_ubuntu_deps() {
    log_info "Installing dependencies for Ubuntu/Debian..."
    
    sudo apt-get update
    sudo apt-get install -y \
        build-essential \
        cmake \
        gettext \
        libtool \
        libtool-bin \
        autoconf \
        automake \
        pkg-config \
        unzip \
        curl \
        git \
        ninja-build \
        python3 \
        python3-pip \
        python3-venv \
        nodejs \
        npm \
        ripgrep \
        fd-find \
        bat \
        fzf \
        tree \
        wget \
        ca-certificates \
        gnupg \
        lsb-release
    
    # Install additional Python packages
    pip3 install --user pynvim
    
    log_success "Ubuntu/Debian dependencies installed"
}

# Install dependencies for RHEL/CentOS/Fedora
install_rhel_deps() {
    log_info "Installing dependencies for RHEL/CentOS/Fedora..."
    
    # Detect if it's Fedora or RHEL/CentOS
    if command -v dnf &> /dev/null; then
        PKG_MGR="dnf"
    else
        PKG_MGR="yum"
    fi
    
    sudo $PKG_MGR groupinstall -y "Development Tools"
    sudo $PKG_MGR install -y \
        cmake \
        gettext \
        libtool \
        autoconf \
        automake \
        pkgconfig \
        unzip \
        curl \
        git \
        ninja-build \
        python3 \
        python3-pip \
        nodejs \
        npm \
        ripgrep \
        fd-find \
        bat \
        fzf \
        tree \
        wget \
        ca-certificates \
        gnupg
    
    # Install additional Python packages
    pip3 install --user pynvim
    
    log_success "RHEL/CentOS/Fedora dependencies installed"
}

# Install dependencies for Arch Linux
install_arch_deps() {
    log_info "Installing dependencies for Arch Linux..."
    
    sudo pacman -S --noconfirm \
        base-devel \
        cmake \
        gettext \
        libtool \
        autoconf \
        automake \
        pkg-config \
        unzip \
        curl \
        git \
        ninja-build \
        python \
        python-pip \
        nodejs \
        npm \
        ripgrep \
        fd \
        bat \
        fzf \
        tree \
        wget \
        ca-certificates \
        gnupg
    
    # Install additional Python packages
    pip install --user pynvim
    
    log_success "Arch Linux dependencies installed"
}

# Install dependencies for macOS
install_macos_deps() {
    log_info "Installing dependencies for macOS..."
    
    # Check if Homebrew is installed
    if ! command -v brew &> /dev/null; then
        log_info "Installing Homebrew..."
        
        # Verify Homebrew installation script before execution
        local brew_install_url="https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh"
        local brew_install_script=$(mktemp)
        
        if curl -fsSL "$brew_install_url" -o "$brew_install_script"; then
            # Basic validation - check for expected content
            if grep -q "Homebrew" "$brew_install_script" && grep -q "install" "$brew_install_script"; then
                log_info "Homebrew installation script validated"
                /bin/bash "$brew_install_script"
                rm "$brew_install_script"
            else
                log_error "Homebrew installation script validation failed"
                rm "$brew_install_script"
                exit 1
            fi
        else
            log_error "Failed to download Homebrew installation script"
            exit 1
        fi
        
        # Add Homebrew to PATH for Apple Silicon Macs
        if [[ $(uname -m) == "arm64" ]]; then
            echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zshrc
            eval "$(/opt/homebrew/bin/brew shellenv)"
        fi
    fi
    
    brew install \
        cmake \
        gettext \
        libtool \
        autoconf \
        automake \
        pkg-config \
        unzip \
        curl \
        git \
        ninja-build \
        python \
        node \
        ripgrep \
        fd \
        bat \
        fzf \
        tree \
        wget
    
    # Install additional Python packages
    pip3 install --user pynvim
    
    log_success "macOS dependencies installed"
}

# Install dependencies for Windows WSL
install_wsl_deps() {
    log_info "Installing dependencies for Windows WSL..."
    
    # Update package list
    sudo apt-get update
    
    # Install basic dependencies
    sudo apt-get install -y \
        build-essential \
        cmake \
        gettext \
        libtool \
        libtool-bin \
        autoconf \
        automake \
        pkg-config \
        unzip \
        curl \
        git \
        ninja-build \
        python3 \
        python3-pip \
        python3-venv \
        nodejs \
        npm \
        ripgrep \
        fd-find \
        bat \
        fzf \
        tree \
        wget \
        ca-certificates \
        gnupg \
        lsb-release
    
    # Install additional Python packages
    pip3 install --user pynvim
    
    # Install Node.js LTS if not already installed
    if ! command -v node &> /dev/null; then
        log_info "Installing Node.js LTS..."
        local node_script=$(mktemp)
        if curl -fsSL https://deb.nodesource.com/setup_lts.x -o "$node_script"; then
            # Basic validation - check for expected content
            if grep -q "nodejs" "$node_script" && grep -q "setup" "$node_script"; then
                log_info "Node.js installation script validated"
                sudo bash "$node_script"
                sudo apt-get install -y nodejs
                rm "$node_script"
            else
                log_error "Node.js installation script validation failed"
                rm "$node_script"
                exit 1
            fi
        else
            log_error "Failed to download Node.js installation script"
            exit 1
        fi
    fi
    
    log_success "Windows WSL dependencies installed"
}

# Install language servers efficiently
install_language_servers() {
    log_info "Installing language servers..."
    
    # Create a temporary directory for language server installations
    local temp_dir=$(mktemp -d)
    local original_dir=$(pwd)
    
    # Ensure cleanup on exit
    trap "cd '$original_dir' && rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    
    # Install only essential language servers to avoid conflicts
    log_info "Installing essential Node.js language servers..."
    local essential_servers=(
        "typescript"
        "typescript-language-server"
        "pyright"
        "bash-language-server"
    )
    
    if timeout 300 npm install -g "${essential_servers[@]}"; then
        log_success "Essential Node.js language servers installed"
    else
        log_warning "Essential Node.js language server installation timed out or failed"
    fi
    
    # Install Python language servers with user flag to avoid conflicts
    log_info "Installing Python language servers..."
    if timeout 300 pip3 install --user --upgrade \
        jedi-language-server \
        python-lsp-server; then
        log_success "Python language servers installed"
    else
        log_warning "Python language server installation timed out or failed"
    fi
    
    log_success "Language server installation completed"
}

# Verify installation
verify_installation() {
    log_info "Verifying installation..."
    
    local missing_deps=()
    
    # Check for essential tools
    local essential_tools=("git" "cmake" "python3" "node")
    for tool in "${essential_tools[@]}"; do
        if ! command -v "$tool" &> /dev/null; then
            missing_deps+=("$tool")
        fi
    done
    
    # Check for optional but recommended tools
    local optional_tools=("rg" "fd" "bat" "fzf" "tree")
    for tool in "${optional_tools[@]}"; do
        if ! command -v "$tool" &> /dev/null; then
            log_warning "$tool not found (optional but recommended)"
        fi
    done
    
    if [[ ${#missing_deps[@]} -gt 0 ]]; then
        log_error "Missing essential dependencies: ${missing_deps[*]}"
        return 1
    fi
    
    log_success "All essential dependencies are installed"
    return 0
}

# Main installation function
main() {
    echo "=========================================="
    echo "  Vesemir - Install Dependencies"
    echo "=========================================="
    echo
    
    local platform="$1"
    
    if [[ -z "$platform" ]]; then
        log_error "Platform not specified"
        log_info "Usage: $0 <platform>"
        log_info "Supported platforms: ubuntu, rhel, arch, macos, wsl"
        exit 1
    fi
    
    case "$platform" in
        ubuntu)
            install_ubuntu_deps
            ;;
        rhel)
            install_rhel_deps
            ;;
        arch)
            install_arch_deps
            ;;
        macos)
            install_macos_deps
            ;;
        wsl)
            install_wsl_deps
            ;;
        *)
            log_error "Unsupported platform: $platform"
            log_info "Supported platforms: ubuntu, rhel, arch, macos, wsl"
            exit 1
            ;;
    esac
    
    install_language_servers
    verify_installation
    
    log_success "🎉 All dependencies installed successfully!"
    echo
    echo "Installed components:"
    echo "- Build tools (gcc, cmake, make, etc.)"
    echo "- Python 3 with pynvim"
    echo "- Node.js with language servers"
    echo "- Essential CLI tools (ripgrep, fd, bat, fzf)"
    echo "- Language servers for multiple languages"
    echo
    echo "You can now run the build script to compile Neovim"
}

# Run main function
main "$@"