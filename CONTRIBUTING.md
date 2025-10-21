# Contributing to Vesemir

Thank you for your interest in contributing to Vesemir! This document provides guidelines and information for contributors.

## Code of Conduct

This project and everyone participating in it is governed by our commitment to creating a welcoming and inclusive environment for all contributors.

## How to Contribute

### Reporting Issues

1. Check if the issue already exists in the [Issues](https://github.com/yourusername/vesemir/issues) section
2. Use the issue template and provide detailed information
3. Include system information (OS, version, etc.)
4. Provide steps to reproduce the issue

### Suggesting Enhancements

1. Check if the enhancement is already suggested
2. Use the enhancement template
3. Provide a clear description of the proposed feature
4. Explain why this enhancement would be useful

### Pull Requests

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test your changes thoroughly
5. Commit your changes (`git commit -m 'Add some amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

## Development Guidelines

### Code Style

- Follow existing code patterns and conventions
- Use meaningful variable and function names
- Add comments for complex logic
- Ensure proper error handling

### Testing

- Test your changes on multiple platforms if possible
- Run the test suite: `./tests/test_installation.sh`
- Verify installation works: `./configs/tools/verify_install.sh`

### Documentation

- Update relevant documentation files
- Add comments for new functions
- Update README.md if adding new features
- Update CHANGELOG.md for significant changes

## Project Structure

```
vesemir/
├── configs/           # Configuration files
│   ├── alacritty/     # Terminal emulator config
│   ├── nvim/          # Neovim configuration
│   ├── tmux/          # Tmux configuration
│   └── tools/         # Installation scripts
├── docs/              # Documentation
├── tests/             # Test files
└── bin/               # Helper binaries
```

## Areas for Contribution

### High Priority
- Bug fixes and security improvements
- Performance optimizations
- Documentation improvements
- Cross-platform compatibility

### Medium Priority
- New theme support
- Additional language configurations
- Helper CLI utilities
- Advanced documentation

### Low Priority
- Additional editor support (Helix, etc.)
- CI/CD pipeline improvements
- Advanced customization options

## Getting Help

- Check the [README.md](README.md) for basic information
- Review the [documentation](docs/) for detailed guides
- Open an issue for questions or problems
- Check existing issues and discussions

## License

By contributing to Vesemir, you agree that your contributions will be licensed under the MIT License.

## Recognition

Contributors will be recognized in the project's README and release notes. Thank you for helping make Vesemir better!