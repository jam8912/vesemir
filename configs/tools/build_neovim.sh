#!/bin/bash

# Ensure we use GNU make
export PATH="/usr/local/opt/make/libexec/gnubin:$PATH"

# Vesemir - Build Neovim from Source
# This script builds Neovim from the latest source code

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
NVIM_VERSION="0.11.4"
BUILD_DIR="$HOME/.local/src/neovim"
INSTALL_PREFIX="$HOME/.local"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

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

# Detect platform
detect_platform() {
    case "$(uname -s)" in
        Linux*)
            if command -v apt-get &> /dev/null; then
                PLATFORM="ubuntu"
            elif command -v yum &> /dev/null; then
                PLATFORM="rhel"
            elif command -v pacman &> /dev/null; then
                PLATFORM="arch"
            else
                PLATFORM="linux"
            fi
            ;;
        Darwin*)
            PLATFORM="macos"
            ;;
        CYGWIN*|MINGW32*|MSYS*|MINGW*)
            PLATFORM="windows"
            ;;
        *)
            PLATFORM="unknown"
            ;;
    esac
    
    log_info "Detected platform: $PLATFORM"
}

# Try to install Neovim via Homebrew first
install_neovim_homebrew() {
    if command -v brew &> /dev/null; then
        log_info "Installing Neovim via Homebrew..."
        if brew install neovim >/dev/null 2>&1; then
            log_success "Neovim installed via Homebrew"
            return 0
        else
            log_warning "Failed to install Neovim via Homebrew, will build from source"
            return 1
        fi
    else
        log_info "Homebrew not available, will build from source"
        return 1
    fi
}

# Check if Neovim is already installed and up to date
check_existing_neovim() {
    if command -v nvim &> /dev/null; then
        local current_version=$(nvim --version | head -n1 | cut -d' ' -f2 | sed 's/^v//')
        log_info "Current Neovim version: $current_version"
        
        # Compare versions (simple string comparison)
        if [[ "$current_version" == "$NVIM_VERSION" ]]; then
            log_success "Neovim $NVIM_VERSION is already installed and up to date"
            return 0
        else
            log_info "Neovim version mismatch, will try Homebrew first"
            return 1
        fi
    else
        log_info "Neovim not found, will try Homebrew first"
        return 1
    fi
}

# Install build dependencies
install_build_deps() {
    log_info "Installing build dependencies for $PLATFORM..."
    
    case "$PLATFORM" in
        ubuntu)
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
                ninja
            ;;
        rhel)
            sudo yum groupinstall -y "Development Tools"
            sudo yum install -y \
                cmake \
                gettext \
                libtool \
                autoconf \
                automake \
                pkgconfig \
                unzip \
                curl \
                git \
                ninja
            ;;
        arch)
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
                ninja
            ;;
        macos)
            if ! command -v brew &> /dev/null; then
                log_error "Homebrew not found. Please install Homebrew first."
                exit 1
            fi
            brew install \
                make \
                cmake \
                gettext \
                libtool \
                autoconf \
                automake \
                pkg-config \
                unzip \
                curl \
                git \
                ninja
            ;;
        *)
            log_warning "Unknown platform: $PLATFORM"
            log_info "Please ensure you have the following installed:"
            log_info "- C compiler (gcc/clang)"
            log_info "- CMake 3.1+"
            log_info "- Git"
            log_info "- Make"
            log_info "- Gettext"
            log_info "- Libtool"
            log_info "- Autoconf/Automake"
            log_info "- Pkg-config"
            log_info "- Unzip"
            log_info "- Curl"
            log_info "- Ninja-build"
            ;;
    esac
}

# Clone or update Neovim repository
setup_repository() {
    log_info "Setting up Neovim repository..."
    
    # Create build directory
    mkdir -p "$BUILD_DIR"
    cd "$BUILD_DIR"
    
    if [[ -d ".git" ]]; then
        log_info "Updating existing repository..."
        if timeout 300 git fetch --all --tags; then
            git checkout master
            git pull origin master
        else
            log_warning "Git fetch timed out, continuing with existing repository"
        fi
    else
        log_info "Cloning Neovim repository..."
        if timeout 600 git clone https://github.com/neovim/neovim.git .; then
            log_success "Repository cloned successfully"
        else
            log_error "Failed to clone Neovim repository (timeout or network issue)"
            exit 1
        fi
    fi
    
    # Checkout specific version
    log_info "Checking out version $NVIM_VERSION..."
    if git checkout "v$NVIM_VERSION"; then
        log_success "Checked out version $NVIM_VERSION"
    else
        log_error "Failed to checkout version $NVIM_VERSION"
        log_info "Available tags:"
        git tag | tail -10
        exit 1
    fi
}

# Build Neovim
build_neovim() {
    log_info "Building Neovim..."
    
    local original_dir=$(pwd)
    cd "$BUILD_DIR"
    
    # Ensure cleanup on exit
    trap "cd '$original_dir'" EXIT
    
    # Clean previous build
    if [[ -d "build" ]]; then
        log_info "Cleaning previous build..."
        rm -rf build
    fi
    
    # Configure build
    log_info "Configuring build..."
    if make CMAKE_BUILD_TYPE=RelWithDebInfo \
         CMAKE_EXTRA_FLAGS="-DCMAKE_INSTALL_PREFIX=$INSTALL_PREFIX"; then
        log_success "Build configuration completed"
    else
        log_error "Build configuration failed"
        # Clean up failed build artifacts
        rm -rf build
        exit 1
    fi
    
    # Build with timeout and proper resource management
    log_info "Compiling Neovim (this may take a while)..."
    local build_timeout=1800  # 30 minutes
    local parallel_jobs=$(nproc 2>/dev/null || echo 4)
    
    # Limit parallel jobs to prevent system overload
    if [[ $parallel_jobs -gt 8 ]]; then
        parallel_jobs=8
    fi
    
    if timeout "$build_timeout" make -j"$parallel_jobs"; then
        log_success "Build completed"
    else
        log_error "Build timed out after $((build_timeout / 60)) minutes"
        log_info "Cleaning up failed build artifacts..."
        rm -rf build
        log_info "You may want to try building with fewer parallel jobs: make -j2"
        exit 1
    fi
}

# Install Neovim
install_neovim() {
    log_info "Installing Neovim..."
    
    cd "$BUILD_DIR"
    
    # Install
    make install
    
    # Add to PATH if not already there
    local shell_rc=""
    case "$SHELL" in
        */zsh)
            shell_rc="$HOME/.zshrc"
            ;;
        */bash)
            shell_rc="$HOME/.bashrc"
            ;;
        *)
            shell_rc="$HOME/.profile"
            ;;
    esac
    
    if [[ -f "$shell_rc" ]] && ! grep -q "$INSTALL_PREFIX/bin" "$shell_rc"; then
        echo "export PATH=\"$INSTALL_PREFIX/bin:\$PATH\"" >> "$shell_rc"
        log_info "Added $INSTALL_PREFIX/bin to PATH in $shell_rc"
        log_info "Please restart your shell or run: source $shell_rc"
    fi
    
    # Verify installation
    if command -v nvim &> /dev/null; then
        local installed_version=$(nvim --version | head -n1 | cut -d' ' -f2)
        log_success "Neovim $installed_version installed successfully"
    else
        log_error "Neovim installation failed"
        exit 1
    fi
}

# Main build function
main() {
    echo "=========================================="
    echo "  Vesemir - Build Neovim"
    echo "=========================================="
    echo
    
    detect_platform
    
    # Check if update is requested
    if [[ "$1" == "--update" ]]; then
        log_info "Update mode: will rebuild even if Neovim is installed"
    elif check_existing_neovim; then
        log_info "Neovim is already up to date, skipping build"
        exit 0
    fi
    
    # Try to install via Homebrew first
    if install_neovim_homebrew; then
        # Verify the Homebrew installation
        if check_existing_neovim; then
            log_success "Neovim installed via Homebrew and is up to date"
            exit 0
        else
            log_warning "Homebrew Neovim version mismatch, will build from source"
        fi
    fi
    
    # If Homebrew installation failed or version mismatch, build from source
    install_build_deps
    setup_repository
    build_neovim
    install_neovim
    
    log_success "🎉 Neovim build and installation completed!"
    echo
    echo "Neovim has been installed to: $INSTALL_PREFIX/bin/nvim"
    echo "Make sure $INSTALL_PREFIX/bin is in your PATH"
    echo
    echo "You can now run: nvim"
}

# Run main function
main "$@"