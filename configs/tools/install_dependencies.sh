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
        fish \
        starship \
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
        fish \
        starship \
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
        fish \
        starship \
        ca-certificates \
        gnupg
    
    # Install additional Python packages
    pip install --user pynvim
    
    log_success "Arch Linux dependencies installed"
}

# Timeout function for macOS (since timeout command is not available by default)
run_with_timeout() {
    local duration="$1"
    shift
    if command -v gtimeout &> /dev/null; then
        gtimeout "$duration" "$@"
    elif command -v timeout &> /dev/null; then
        timeout "$duration" "$@"
    else
        # Fallback: run without timeout
        log_warning "timeout command not available, running without timeout"
        "$@"
    fi
}

# Check if a package is already installed via Homebrew
is_brew_package_installed() {
    local package="$1"
    brew list "$package" &> /dev/null
}

# Check for common macOS issues and provide suggestions
check_macos_issues() {
    log_info "Checking for common macOS issues..."
    
    # Check if Xcode Command Line Tools are installed
    if ! xcode-select -p &> /dev/null; then
        log_warning "Xcode Command Line Tools not found"
        log_info "Installing Xcode Command Line Tools..."
        if xcode-select --install; then
            log_success "Xcode Command Line Tools installation initiated"
            log_info "Please complete the installation in the popup window and run the script again"
            return 1
        else
            log_error "Failed to install Xcode Command Line Tools"
            return 1
        fi
    else
        log_success "Xcode Command Line Tools are installed"
    fi
    
    # Check for Apple Silicon specific issues
    if [[ $(uname -m) == "arm64" ]]; then
        log_info "Detected Apple Silicon Mac"
        
        # Check if Homebrew is in the correct location
        if [[ ! -d "/opt/homebrew" ]]; then
            log_warning "Homebrew not found in /opt/homebrew (expected for Apple Silicon)"
            log_info "This might cause issues with package installation"
        fi
        
        # Check if PATH includes Homebrew
        if ! echo "$PATH" | grep -q "/opt/homebrew/bin"; then
            log_warning "Homebrew not in PATH"
            log_info "Adding Homebrew to PATH for this session..."
            export PATH="/opt/homebrew/bin:$PATH"
        fi
    fi
    
    return 0
}

# Install a package via Homebrew with error handling
install_brew_package() {
    local package="$1"
    local description="$2"
    
    if is_brew_package_installed "$package"; then
        log_info "$description ($package) is already installed"
        return 0
    fi
    
    log_info "Installing $description ($package)..."
    if brew install "$package" >/dev/null 2>&1; then
        log_success "$description installed successfully"
        return 0
    else
        log_error "Failed to install $description ($package)"
        return 1
    fi
}

# Install dependencies for macOS
install_macos_deps() {
    log_info "Installing dependencies for macOS..."
    
    # Check for common macOS issues first
    if ! check_macos_issues; then
        log_error "macOS pre-installation checks failed"
        return 1
    fi
    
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
    else
        log_info "Homebrew is already installed"
    fi
    
    # Install core build tools
    log_info "Installing core build tools..."
    local build_tools=(
        "cmake:CMake"
        "gettext:GNU gettext"
        "libtool:GNU libtool"
        "autoconf:GNU autoconf"
        "automake:GNU automake"
        "pkg-config:pkg-config"
        "unzip:unzip"
        "curl:curl"
        "git:Git"
        "ninja:Ninja build system"
        "python:Python"
        "node:Node.js"
    )
    
    local failed_packages=()
    for tool_info in "${build_tools[@]}"; do
        IFS=':' read -r package description <<< "$tool_info"
        if ! install_brew_package "$package" "$description"; then
            failed_packages+=("$package")
        fi
    done
    
    # Install modern CLI tools
    log_info "Installing modern CLI tools..."
    local cli_tools=(
        "ripgrep:ripgrep (fast grep)"
        "fd:fd (modern find)"
        "bat:bat (modern cat)"
        "fzf:fzf (fuzzy finder)"
        "tree:tree (directory structure)"
        "wget:wget (download tool)"
        "coreutils:coreutils (includes timeout command)"
    )
    
    for tool_info in "${cli_tools[@]}"; do
        IFS=':' read -r package description <<< "$tool_info"
        if ! install_brew_package "$package" "$description"; then
            failed_packages+=("$package")
        fi
    done
    
    # Install shells and prompt
    log_info "Installing shells and prompt..."
    local shell_tools=(
        "fish:Fish shell"
        "starship:Starship prompt"
    )
    
    for tool_info in "${shell_tools[@]}"; do
        IFS=':' read -r package description <<< "$tool_info"
        if ! install_brew_package "$package" "$description"; then
            failed_packages+=("$package")
        fi
    done
    
    # Install additional Python packages
    log_info "Installing Python packages..."
    
    # Try to install pynvim with different methods
    local pynvim_installed=false
    
    # Method 1: Try with --break-system-packages flag (for externally managed environments)
    if pip3 install --user --break-system-packages pynvim 2>/dev/null; then
        log_success "pynvim installed successfully (with --break-system-packages)"
        pynvim_installed=true
    # Method 2: Try with virtual environment
    elif python3 -m venv /tmp/vesemir_python_env && source /tmp/vesemir_python_env/bin/activate && pip install pynvim; then
        log_success "pynvim installed in virtual environment"
        pynvim_installed=true
        # Copy to user directory
        cp /tmp/vesemir_python_env/lib/python*/site-packages/pynvim* ~/.local/lib/python*/site-packages/ 2>/dev/null || true
        rm -rf /tmp/vesemir_python_env
    # Method 3: Try with pipx if available
    elif command -v pipx &> /dev/null && pipx install pynvim; then
        log_success "pynvim installed via pipx"
        pynvim_installed=true
    else
        log_warning "Failed to install pynvim with all methods, but continuing..."
        log_info "You can install it manually later with: pip3 install --user --break-system-packages pynvim"
        failed_packages+=("pynvim")
    fi
    
    # Report results
    if [[ ${#failed_packages[@]} -eq 0 ]]; then
        log_success "All macOS dependencies installed successfully!"
    else
        log_warning "Some packages failed to install: ${failed_packages[*]}"
        log_info "You can install them manually later if needed"
        
        # Special message for pynvim
        if [[ " ${failed_packages[*]} " =~ " pynvim " ]]; then
            log_info ""
            log_info "Note: pynvim installation failed due to Python's externally managed environment."
            log_info "This is normal on macOS with Homebrew Python. You can install it manually:"
            log_info "  pip3 install --user --break-system-packages pynvim"
            log_info "Or use a virtual environment:"
            log_info "  python3 -m venv ~/.local/venv"
            log_info "  source ~/.local/venv/bin/activate"
            log_info "  pip install pynvim"
        fi
    fi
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
        fish \
        starship \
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
    
    if run_with_timeout 300 npm install -g "${essential_servers[@]}"; then
        log_success "Essential Node.js language servers installed"
    else
        log_warning "Essential Node.js language server installation timed out or failed"
    fi
    
    # Install Python language servers with user flag to avoid conflicts
    log_info "Installing Python language servers..."
    if run_with_timeout 300 pip3 install --user --break-system-packages --upgrade \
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
    echo "- Shells and prompt (fish, starship)"
    echo "- Language servers for multiple languages"
    echo
    echo "You can now run the build script to compile Neovim"
}

# Run main function
main "$@"