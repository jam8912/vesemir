#!/bin/bash
# =============================================================================
# Vesemir Installation Test Script
# Validates that all components are properly installed and configured
# =============================================================================

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Test results
TESTS_PASSED=0
TESTS_FAILED=0
TOTAL_TESTS=0

# Function to print test results
print_test() {
    local test_name="$1"
    local status="$2"
    local message="$3"
    
    TOTAL_TESTS=$((TOTAL_TESTS + 1))
    
    if [ "$status" = "PASS" ]; then
        echo -e "${GREEN}✓${NC} $test_name: $message"
        TESTS_PASSED=$((TESTS_PASSED + 1))
    else
        echo -e "${RED}✗${NC} $test_name: $message"
        TESTS_FAILED=$((TESTS_FAILED + 1))
    fi
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to check if file exists
file_exists() {
    [ -f "$1" ]
}

# Function to check if directory exists
dir_exists() {
    [ -d "$1" ]
}

echo -e "${BLUE}🚀 Vesemir Installation Test${NC}"
echo "=================================="
echo

# Test 1: Check if required commands are installed
echo -e "${YELLOW}Testing Required Commands...${NC}"

if command_exists "alacritty"; then
    print_test "Alacritty" "PASS" "Terminal emulator installed"
else
    print_test "Alacritty" "FAIL" "Terminal emulator not found"
fi

if command_exists "tmux"; then
    print_test "Tmux" "PASS" "Terminal multiplexer installed"
else
    print_test "Tmux" "FAIL" "Terminal multiplexer not found"
fi

if command_exists "nvim"; then
    print_test "Neovim" "PASS" "Text editor installed"
else
    print_test "Neovim" "FAIL" "Text editor not found"
fi

if command_exists "zsh"; then
    print_test "Zsh" "PASS" "Shell installed"
else
    print_test "Zsh" "FAIL" "Shell not found"
fi

if command_exists "fish"; then
    print_test "Fish" "PASS" "Alternative shell installed"
else
    print_test "Fish" "FAIL" "Alternative shell not found"
fi

if command_exists "starship"; then
    print_test "Starship" "PASS" "Prompt installed"
else
    print_test "Starship" "FAIL" "Prompt not found"
fi

echo

# Test 2: Check if configuration files exist
echo -e "${YELLOW}Testing Configuration Files...${NC}"

if file_exists "$HOME/.config/alacritty/alacritty.toml"; then
    print_test "Alacritty Config" "PASS" "Configuration file exists"
else
    print_test "Alacritty Config" "FAIL" "Configuration file not found"
fi

if file_exists "$HOME/.config/tmux/tmux.conf"; then
    print_test "Tmux Config" "PASS" "Configuration file exists"
else
    print_test "Tmux Config" "FAIL" "Configuration file not found"
fi

if file_exists "$HOME/.config/nvim/init.lua"; then
    print_test "Neovim Config" "PASS" "Configuration file exists"
else
    print_test "Neovim Config" "FAIL" "Configuration file not found"
fi

if file_exists "$HOME/.zshrc"; then
    print_test "Zsh Config" "PASS" "Configuration file exists"
else
    print_test "Zsh Config" "FAIL" "Configuration file not found"
fi

if file_exists "$HOME/.config/fish/config.fish"; then
    print_test "Fish Config" "PASS" "Configuration file exists"
else
    print_test "Fish Config" "FAIL" "Configuration file not found"
fi

if file_exists "$HOME/.config/starship.toml"; then
    print_test "Starship Config" "PASS" "Configuration file exists"
else
    print_test "Starship Config" "FAIL" "Configuration file not found"
fi

echo

# Test 3: Check if theme files exist
echo -e "${YELLOW}Testing Theme Files...${NC}"

if file_exists "$HOME/.config/alacritty/themes/dracula.toml"; then
    print_test "Dracula Theme" "PASS" "Theme file exists"
else
    print_test "Dracula Theme" "FAIL" "Theme file not found"
fi

if file_exists "$HOME/.config/alacritty/themes/gruvbox.toml"; then
    print_test "Gruvbox Theme" "PASS" "Theme file exists"
else
    print_test "Gruvbox Theme" "FAIL" "Theme file not found"
fi

if file_exists "$HOME/.config/alacritty/themes/nord.toml"; then
    print_test "Nord Theme" "PASS" "Theme file exists"
else
    print_test "Nord Theme" "FAIL" "Theme file not found"
fi

echo

# Test 4: Check if layout files exist
echo -e "${YELLOW}Testing Tmux Layout Files...${NC}"

if file_exists "$HOME/.config/tmux/layouts/dev.tmux"; then
    print_test "Dev Layout" "PASS" "Layout file exists"
else
    print_test "Dev Layout" "FAIL" "Layout file not found"
fi

if file_exists "$HOME/.config/tmux/layouts/web.tmux"; then
    print_test "Web Layout" "PASS" "Layout file exists"
else
    print_test "Web Layout" "FAIL" "Layout file not found"
fi

if file_exists "$HOME/.config/tmux/layouts/python.tmux"; then
    print_test "Python Layout" "PASS" "Layout file exists"
else
    print_test "Python Layout" "FAIL" "Layout file not found"
fi

echo

# Test 5: Check if Neovim plugins are installed
echo -e "${YELLOW}Testing Neovim Plugins...${NC}"

if dir_exists "$HOME/.local/share/nvim/lazy"; then
    print_test "Lazy.nvim" "PASS" "Plugin manager installed"
else
    print_test "Lazy.nvim" "FAIL" "Plugin manager not found"
fi

if file_exists "$HOME/.config/nvim/lazy-lock.json"; then
    print_test "Plugin Lock File" "PASS" "Plugin lock file exists"
else
    print_test "Plugin Lock File" "FAIL" "Plugin lock file not found"
fi

echo

# Test 6: Check if tmux plugins are installed
echo -e "${YELLOW}Testing Tmux Plugins...${NC}"

if dir_exists "$HOME/.config/tmux/plugins/tpm"; then
    print_test "TPM" "PASS" "Plugin manager installed"
else
    print_test "TPM" "FAIL" "Plugin manager not found"
fi

echo

# Test 7: Check if modern CLI tools are installed
echo -e "${YELLOW}Testing Modern CLI Tools...${NC}"

if command_exists "eza"; then
    print_test "Eza" "PASS" "Modern ls replacement installed"
else
    print_test "Eza" "FAIL" "Modern ls replacement not found"
fi

if command_exists "bat"; then
    print_test "Bat" "PASS" "Modern cat replacement installed"
else
    print_test "Bat" "FAIL" "Modern cat replacement not found"
fi

if command_exists "rg"; then
    print_test "Ripgrep" "PASS" "Modern grep replacement installed"
else
    print_test "Ripgrep" "FAIL" "Modern grep replacement not found"
fi

if command_exists "fd"; then
    print_test "Fd" "PASS" "Modern find replacement installed"
else
    print_test "Fd" "FAIL" "Modern find replacement not found"
fi

if command_exists "fzf"; then
    print_test "Fzf" "PASS" "Fuzzy finder installed"
else
    print_test "Fzf" "FAIL" "Fuzzy finder not found"
fi

echo

# Test 8: Check if language servers are available
echo -e "${YELLOW}Testing Language Servers...${NC}"

if command_exists "pyright"; then
    print_test "Pyright" "PASS" "Python language server installed"
else
    print_test "Pyright" "FAIL" "Python language server not found"
fi

if command_exists "tsserver"; then
    print_test "TypeScript Server" "PASS" "TypeScript language server installed"
else
    print_test "TypeScript Server" "FAIL" "TypeScript language server not found"
fi

if command_exists "rust-analyzer"; then
    print_test "Rust Analyzer" "PASS" "Rust language server installed"
else
    print_test "Rust Analyzer" "FAIL" "Rust language server not found"
fi

echo

# Summary
echo "=================================="
echo -e "${BLUE}Test Summary${NC}"
echo "=================================="
echo -e "Total Tests: $TOTAL_TESTS"
echo -e "Passed: ${GREEN}$TESTS_PASSED${NC}"
echo -e "Failed: ${RED}$TESTS_FAILED${NC}"

if [ $TESTS_FAILED -eq 0 ]; then
    echo -e "\n${GREEN}🎉 All tests passed! Vesemir is properly installed.${NC}"
    exit 0
else
    echo -e "\n${YELLOW}⚠️  Some tests failed. Please check the installation.${NC}"
    exit 1
fi
