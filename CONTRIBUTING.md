# Contributing to MAClean

Thank you for your interest in contributing to MAClean!

## Project Structure

```
MAClean/
├── src/                     # Source code
│   ├── mac-cleanup.sh       # Main cleanup script
│   └── verify-cleanup.sh    # Verification script
├── scripts/                 # Build and utility scripts
│   ├── install.sh          # Installation script
│   ├── uninstall.sh        # Uninstallation script
│   ├── compile.sh          # Compilation script
│   └── install-global.sh   # Global installation
├── docs/                    # Documentation
│   ├── QUICKSTART.md
│   ├── RELEASE-NOTES.md
│   └── development/        # Development documentation
├── build/                   # Build output (gitignored)
├── archives/                # Release archives
└── old-versions/            # Legacy code for reference
```

## Development Workflow

1. **Source Code**: All active source code is in `src/`
2. **Scripts**: Build and installation scripts are in `scripts/`
3. **Documentation**: User docs in `docs/`, dev docs in `docs/development/`
4. **Building**: Run `scripts/compile.sh` to build the binary
5. **Testing**: Use `src/verify-cleanup.sh` to verify functionality

## Making Changes

1. Fork the repository
2. Create a feature branch
3. Make your changes in the appropriate directory:
   - Script changes → `src/`
   - Build process → `scripts/`
   - Documentation → `docs/`
4. Test your changes
5. Submit a pull request

## Guidelines

- Keep source code in `src/`
- Keep build artifacts out of version control (they go in `build/`)
- Update documentation when adding features
- Follow the existing code style
- Test on macOS before submitting

## Questions?

Open an issue or check the documentation in `docs/`.
