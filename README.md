# Vesemir - Terminal Development Environment

A comprehensive, modern terminal development environment featuring **Alacritty**, **Tmux**, **Neovim**, and **multiple shells** with complete configuration setup, language-specific support, and extensive customization options.

## 🚀 Features

### Core Components
- **Alacritty**: GPU-accelerated terminal emulator with 24-bit color support and multiple themes
- **Tmux**: Terminal multiplexer with vim-like key bindings, session persistence, and layout management
- **Neovim**: Modern text editor with LSP, debugging, testing, and extensive plugin ecosystem
- **Shell Support**: Zsh and Fish configurations with modern CLI tools and Starship prompt

### Neovim Features
- **Plugin Management**: Lazy.nvim for efficient plugin loading with performance optimizations
- **Language Support**: Complete LSP setup for Python, TypeScript, Rust, Lua, Go, C/C++, and more
- **Debugging**: DAP (Debug Adapter Protocol) with visual debugging interface
- **Testing**: Integrated testing frameworks (pytest, jest, neotest)
- **Completion**: nvim-cmp with LuaSnip snippets and auto-completion
- **Syntax Highlighting**: Tree-sitter for advanced parsing
- **Git Integration**: Gitsigns, fugitive, worktree management
- **Fuzzy Finding**: Telescope with fzf integration
- **Formatting & Linting**: Automated code formatting and linting
- **UI Enhancements**: Status line, buffer tabs, file explorer, and more
- **Error Handling**: Comprehensive error handling and logging system
- **Performance**: Optimized lazy loading and caching for faster startup

### Terminal Features
- **Modern CLI Tools**: eza, lazygit, ripgrep, fd, bat, fzf, procs, htop
- **Shell Configurations**: Zsh and Fish with comprehensive aliases and functions
- **Prompt Customization**: Starship with language detection and git integration
- **Nerd Font Support**: Fira Code Nerd Font for icons and symbols
- **24-bit Color**: Full color support across all tools
- **Cross-Platform**: Works on Linux, macOS, and Windows (WSL2)
- **Security**: Validated script downloads and secure installation process
- **Robustness**: Enhanced error handling and recovery mechanisms

### Development Workflow
- **Session Management**: Persistent tmux sessions with automatic restoration
- **Layout Templates**: Pre-configured layouts for development, web, and Python workflows
- **Language-Specific**: Tailored configurations for Python, JavaScript/TypeScript, Rust, and Lua
- **Debugging Support**: Integrated debugging for multiple languages
- **Testing Integration**: Run and debug tests directly from the editor

## 📁 Project Structure

```
vesemir/
├── README.md
├── TODO.md
├── install.sh              # Main installation script
├── uninstall.sh            # Complete removal script
├── update.sh               # Update all components
├── .gitignore
├── configs/
│   ├── alacritty/          # Alacritty terminal configuration
│   │   ├── alacritty.toml
│   │   └── themes/         # Multiple color themes
│   │       ├── dracula.toml
│   │       ├── gruvbox.toml
│   │       └── nord.toml
│   ├── tmux/               # Tmux configuration
│   │   ├── tmux.conf       # Complete tmux configuration
│   │   └── layouts/        # Pre-configured layouts
│   │       ├── dev.tmux
│   │       ├── web.tmux
│   │       └── python.tmux
│   ├── nvim/               # Neovim configuration
│   │   ├── init.lua
│   │   └── lua/
│   │       ├── config/     # Core configuration
│   │       ├── plugins/    # Plugin configurations
│   │       │   └── lang/   # Language-specific configs
│   │       │       ├── python.lua
│   │       │       ├── javascript.lua
│   │       │       ├── rust.lua
│   │       │       └── lua.lua
│   │       └── core/       # Core utilities
│   │           ├── utils.lua
│   │           └── commands.lua
│   ├── zsh/                # Zsh shell configuration
│   │   └── .zshrc
│   ├── fish/               # Fish shell configuration
│   │   └── config.fish
│   └── starship/           # Starship prompt configuration
│       └── starship.toml
├── configs/tools/          # Installation and utility scripts
│   ├── build_neovim.sh
│   ├── install_dependencies.sh
│   ├── verify_install.sh
│   └── backup_old_config.sh
├── docs/                   # Documentation
│   └── tmux.md
├── tests/                  # Test files
│   └── test_installation.sh
└── bin/                    # Helper binaries (empty)
```

## 🛠️ Quick Start

### Prerequisites
- Git
- Build tools (gcc, make, cmake)
- Python 3.8+
- Node.js 16+

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/vesemir.git
   cd vesemir
   ```

2. **Run the installation script:**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **Start your development environment:**
   ```bash
   # Start tmux session
   tmux new-session -d -s dev
   
   # Attach to session
   tmux attach-session -t dev
   
   # Launch Neovim
   nvim
   ```

### Manual Installation

If you prefer to install components individually:

```bash
# Install dependencies
./configs/tools/install_dependencies.sh

# Build Neovim from source
./configs/tools/build_neovim.sh

# Install Alacritty (platform-specific)
# macOS: brew install alacritty
# Ubuntu: sudo apt install alacritty
# Arch: sudo pacman -S alacritty

# Install Tmux
# macOS: brew install tmux
# Ubuntu: sudo apt install tmux
# Arch: sudo pacman -S tmux
```

## 🎨 Configuration

### Alacritty
- **Themes**: One Dark Pro, Dracula, Gruvbox, and Nord themes
- **Font**: Fira Code Nerd Font with ligatures
- **Performance**: GPU acceleration enabled
- **Default Shell**: Fish shell with proper environment setup
- **Customization**: Easy theme switching and key binding customization

### Tmux
- **Sessions**: Persistent sessions with automatic restoration
- **Layouts**: Predefined layouts for development, web, and Python workflows
- **Key Bindings**: Vim-like navigation (Ctrl-a prefix, hjkl movement)
- **Status Bar**: Dracula-themed status bar with powerline separators
- **Color Scheme**: Full Dracula theme integration matching Starship prompt
- **Plugins**: TPM integration with useful plugins

### Neovim
- **Plugin Manager**: Lazy.nvim with lazy loading
- **LSP**: Mason for server management with language-specific configurations
- **Debugging**: DAP integration for Python, JavaScript, Rust, and Lua
- **Testing**: Neotest integration with language-specific adapters
- **Completion**: nvim-cmp with LuaSnip and auto-completion
- **Git**: Fugitive, gitsigns, and worktree management
- **Fuzzy Finding**: Telescope with fzf integration
- **Formatting**: Conform.nvim with language-specific formatters
- **Linting**: nvim-lint with auto-linting on save

### Shells
- **Zsh**: Comprehensive configuration with Zinit plugin manager
- **Fish**: Modern shell configuration with Starship integration and proper environment setup
- **Starship**: Dracula-themed cross-shell prompt with Nerd Font symbols and powerline styling
- **CLI Tools**: Modern alternatives (eza, bat, ripgrep, fd, fzf)
- **Theme Integration**: Cohesive Dracula theme across all terminal components

## 🔧 Customization

### Adding New Plugins
1. Edit `configs/nvim/lua/plugins/` files
2. Run `:Lazy sync` in Neovim
3. Restart Neovim

### Changing Themes
1. Edit `configs/alacritty/alacritty.toml`
2. Edit `configs/nvim/lua/config/options.lua`
3. Restart Alacritty and Neovim

### Tmux Layouts
1. Edit `configs/tmux/layouts/` files
2. Reload tmux config: `tmux source-file ~/.config/tmux/tmux.conf`

## 🧪 Testing

Run the comprehensive test suite to validate your installation:

```bash
# Run the main installation test
./tests/test_installation.sh

# Run the verification script
./configs/tools/verify_install.sh
```

The test suite validates:
- Required commands and dependencies
- Configuration file presence
- Theme and layout files
- Plugin installations
- Language server availability
- Modern CLI tools

## 🔧 Recent Enhancements

The Vesemir project has been enhanced through a comprehensive AI Code Review Protocol, resulting in:

### Security Improvements
- **Script Validation**: All external script downloads are now validated before execution
- **Safe File Operations**: Enhanced safety checks for file and directory operations
- **Secure Installation**: Improved installation process with proper error handling

### Performance Optimizations
- **Lazy Loading**: Neovim plugins now use optimized lazy loading for faster startup
- **Caching**: Added performance caching for improved subsequent loads
- **Plugin Optimization**: Disabled unnecessary plugins for better performance

### Robustness Enhancements
- **Error Handling**: Comprehensive error handling throughout the codebase
- **Logging System**: Enhanced logging with proper error reporting
- **Recovery Mechanisms**: Improved rollback and recovery capabilities

### Code Quality
- **Documentation**: Enhanced function documentation and inline comments
- **Maintainability**: Improved code structure and organization
- **Consistency**: Standardized naming and formatting across all files

## 📚 Documentation

- [Tmux Configuration Guide](docs/tmux.md) - Complete tmux setup and usage
- [Installation Test Results](tests/test_installation.sh) - Validation script
- [Project TODO](TODO.md) - Development roadmap and completed features

## 🎯 Language Support

### Python
- **LSP**: Pyright and Pylsp with type checking
- **Debugging**: debugpy adapter with DAP
- **Testing**: pytest integration with neotest
- **Formatting**: black and isort
- **Linting**: pylint, flake8, mypy
- **Environment**: swenv.nvim for virtual environments

### JavaScript/TypeScript
- **LSP**: tsserver and eslint
- **Debugging**: node-debug2-adapter
- **Testing**: jest integration
- **Formatting**: prettier
- **Linting**: eslint
- **Package Management**: package-info.nvim

### Rust
- **LSP**: rust-analyzer with cargo integration
- **Debugging**: codelldb adapter
- **Testing**: neotest-rust
- **Formatting**: rustfmt
- **Linting**: cargo check
- **Package Management**: crates.nvim

### Lua
- **LSP**: lua_ls with Neovim-specific settings
- **Debugging**: lldb adapter
- **Testing**: neotest-plenary
- **Formatting**: stylua
- **Linting**: luacheck
- **Environment**: neodev.nvim for Neovim development

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [LazyVim](https://github.com/LazyVim/LazyVim) for Neovim inspiration
- [Alacritty](https://github.com/alacritty/alacritty) for the terminal emulator
- [Tmux](https://github.com/tmux/tmux) for terminal multiplexing
- [Nerd Fonts](https://www.nerdfonts.com/) for icon support

---

**Note**: This setup is designed for developers who want a powerful, modern terminal environment without the complexity of managing multiple tools. It focuses on the essential trio that provides maximum productivity with minimal configuration overhead.
