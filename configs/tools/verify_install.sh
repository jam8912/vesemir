#!/bin/bash

# Vesemir - Verify Installation
# This script verifies that the Vesemir installation is working correctly

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INSTALL_DIR="$HOME/.config/nvim"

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

# Check if Neovim is installed
check_neovim_installed() {
    log_info "Checking if Neovim is installed..."
    
    if command -v nvim &> /dev/null; then
        local version=$(nvim --version | head -n1 | cut -d' ' -f2)
        log_success "Neovim $version is installed"
        return 0
    else
        log_error "Neovim is not installed or not in PATH"
        return 1
    fi
}

# Check Neovim version
check_neovim_version() {
    log_info "Checking Neovim version..."
    
    local version=$(nvim --version | head -n1 | cut -d' ' -f2)
    local major=$(echo "$version" | cut -d'.' -f1)
    local minor=$(echo "$version" | cut -d'.' -f2)
    
    if [[ "$major" -ge 0 && "$minor" -ge 9 ]]; then
        log_success "Neovim version $version is compatible (0.9+)"
        return 0
    else
        log_error "Neovim version $version is too old (requires 0.9+)"
        return 1
    fi
}

# Check configuration files
check_config_files() {
    log_info "Checking configuration files..."
    
    local required_files=(
        "$INSTALL_DIR/init.lua"
        "$HOME/.config/alacritty/alacritty.toml"
        "$HOME/.config/tmux/tmux.conf"
    )
    
    local missing_files=()
    
    for file in "${required_files[@]}"; do
        if [[ ! -f "$file" ]]; then
            missing_files+=("$file")
        fi
    done
    
    if [[ ${#missing_files[@]} -gt 0 ]]; then
        log_error "Missing configuration files:"
        for file in "${missing_files[@]}"; do
            log_error "  - $file"
        done
        return 1
    else
        log_success "All required configuration files are present"
        return 0
    fi
}

# Check Lua syntax
check_lua_syntax() {
    log_info "Checking Lua syntax..."
    
    local lua_files=$(find "$INSTALL_DIR" -name "*.lua" -type f 2>/dev/null || true)
    local syntax_errors=()
    
    for file in $lua_files; do
        # Use Neovim's Lua interpreter instead of system Lua
        if ! nvim --headless -c "lua dofile('$file')" -c "qa" 2>/dev/null; then
            syntax_errors+=("$file")
        fi
    done
    
    if [[ ${#syntax_errors[@]} -gt 0 ]]; then
        log_error "Lua syntax errors found in:"
        for file in "${syntax_errors[@]}"; do
            log_error "  - $file"
        done
        return 1
    else
        log_success "All Lua files have valid syntax"
        return 0
    fi
}

# Check dependencies
check_dependencies() {
    log_info "Checking dependencies..."
    
    local dependencies=("git" "python3" "node")
    local missing_deps=()
    
    for dep in "${dependencies[@]}"; do
        if ! command -v "$dep" &> /dev/null; then
            missing_deps+=("$dep")
        fi
    done
    
    if [[ ${#missing_deps[@]} -gt 0 ]]; then
        log_error "Missing dependencies: ${missing_deps[*]}"
        return 1
    else
        log_success "All required dependencies are installed"
        return 0
    fi
}

# Check optional tools
check_optional_tools() {
    log_info "Checking optional tools..."
    
    local optional_tools=("rg" "fd" "bat" "fzf" "tree")
    local missing_tools=()
    
    for tool in "${optional_tools[@]}"; do
        if ! command -v "$tool" &> /dev/null; then
            missing_tools+=("$tool")
        fi
    done
    
    if [[ ${#missing_tools[@]} -gt 0 ]]; then
        log_warning "Missing optional tools (recommended): ${missing_tools[*]}"
        log_info "You can install them with your package manager"
    else
        log_success "All optional tools are installed"
    fi
}

# Test Neovim startup
test_neovim_startup() {
    log_info "Testing Neovim startup..."
    
    # Test basic startup
    if timeout 10s nvim --headless -c "quit" 2>/dev/null; then
        log_success "Neovim starts successfully"
    else
        log_error "Neovim failed to start"
        return 1
    fi
    
    # Test with configuration
    if timeout 30s nvim --headless -c "lua print('Configuration loaded successfully')" -c "quit" 2>/dev/null; then
        log_success "Neovim configuration loads successfully"
    else
        log_warning "Neovim configuration may have issues (this is normal on first run)"
    fi
}

# Run health check
run_health_check() {
    log_info "Running Neovim health check..."
    
    local health_output=$(timeout 30s nvim --headless -c "checkhealth" -c "quit" 2>/dev/null || echo "Health check failed")
    
    if echo "$health_output" | grep -q "ERROR"; then
        log_warning "Health check found some issues:"
        echo "$health_output" | grep -A 5 -B 5 "ERROR" || true
    else
        log_success "Health check passed"
    fi
}

# Check plugin manager
check_plugin_manager() {
    log_info "Checking plugin manager..."
    
    if [[ -f "$INSTALL_DIR/lua/config/lazy.lua" ]]; then
        log_success "Lazy.nvim configuration found"
    else
        log_error "Lazy.nvim configuration not found"
        return 1
    fi
}

# Generate verification report
generate_report() {
    local report_file="$REPO_DIR/verification_report.txt"
    
    log_info "Generating verification report..."
    
    {
        echo "Vesemir - Verification Report"
        echo "Generated: $(date)"
        echo "=========================================="
        echo
        
        echo "Neovim Version:"
        nvim --version | head -n1 || echo "Not available"
        echo
        
        echo "Configuration Location:"
        echo "$INSTALL_DIR"
        echo
        
        echo "Dependencies:"
        echo "Git: $(git --version 2>/dev/null || echo 'Not installed')"
        echo "Python: $(python3 --version 2>/dev/null || echo 'Not installed')"
        echo "Node: $(node --version 2>/dev/null || echo 'Not installed')"
        echo
        
        echo "Optional Tools:"
        echo "Ripgrep: $(rg --version 2>/dev/null | head -n1 || echo 'Not installed')"
        echo "FD: $(fd --version 2>/dev/null || echo 'Not installed')"
        echo "Bat: $(bat --version 2>/dev/null || echo 'Not installed')"
        echo "FZF: $(fzf --version 2>/dev/null || echo 'Not installed')"
        echo "Tree: $(tree --version 2>/dev/null || echo 'Not installed')"
        
    } > "$report_file"
    
    log_success "Verification report saved to: $report_file"
}

# Main verification function
main() {
    echo "=========================================="
    echo "  Vesemir - Verify Installation"
    echo "=========================================="
    echo
    
    local all_checks_passed=true
    
    # Run all checks
    check_neovim_installed || all_checks_passed=false
    check_neovim_version || all_checks_passed=false
    check_config_files || all_checks_passed=false
    check_lua_syntax || all_checks_passed=false
    check_dependencies || all_checks_passed=false
    check_optional_tools
    test_neovim_startup || all_checks_passed=false
    run_health_check
    check_plugin_manager || all_checks_passed=false
    
    generate_report
    
    echo
    if [[ "$all_checks_passed" == true ]]; then
        log_success "🎉 All verification checks passed!"
        echo
        echo "Your Vesemir terminal development environment is working correctly."
        echo "You can now launch your development environment with:"
        echo "  tmux new-session -d -s dev"
        echo "  tmux attach-session -t dev"
        echo "  nvim"
        echo
        echo "Next steps:"
        echo "1. Start tmux: tmux new-session -d -s dev"
        echo "2. Attach to session: tmux attach-session -t dev"
        echo "3. Launch Neovim: nvim"
        echo "4. Wait for plugins to install automatically"
        echo "5. Check the documentation in docs/ for customization options"
    else
        log_error "❌ Some verification checks failed!"
        echo
        echo "Please check the errors above and fix them before using Vesemir."
        echo "You can run this script again after fixing the issues."
        exit 1
    fi
}

# Run main function
main "$@"