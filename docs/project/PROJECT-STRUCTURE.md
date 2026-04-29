# MAClean Project Structure

## Overview
This document describes the reorganized project structure, optimized for GitHub and development.

## Directory Structure

```
MAClean/
├── README.md                      # Main project documentation
├── LICENSE                        # MIT License
├── CONTRIBUTING.md                # Contributing guidelines
├── .gitignore                     # Git ignore rules
├── PROJECT-STRUCTURE.md           # This file
│
├── src/                           # Source Code
│   ├── mac-cleanup.sh             # Main cleanup script (the core tool)
│   └── verify-cleanup.sh          # Verification and validation script
│
├── scripts/                       # Build & Utility Scripts
│   ├── install.sh                 # Standard installation
│   ├── uninstall.sh               # Uninstallation
│   ├── compile.sh                 # Script to binary compilation
│   └── install-global.sh          # Global system installation
│
├── docs/                          # Documentation
│   ├── QUICKSTART.md              # Quick start guide
│   ├── RELEASE-NOTES.md           # Version history and changes
│   ├── BINARY-DISTRIBUTION.md     # Binary distribution guide
│   └── development/               # Development Documentation
│       ├── CLEANUP-SUMMARY.md     # Cleanup implementation details
│       ├── BUGFIX-SUMMARY.md      # Bug fixes and solutions
│       ├── BINARY-ISSUE-SOLUTION.md # Binary compilation issues
│       ├── PROJECT-COMPLETE.md    # Project completion notes
│       ├── RENAME-SUMMARY.md      # Renaming decisions
│       └── V4-COMPLETE.md         # Version 4 completion notes
│
├── build/                         # Build Output (gitignored except .gitkeep)
│   ├── .gitkeep                   # Keep directory in git
│   └── maclean                    # Compiled binary (after build)
│
├── archives/                      # Release Archives (optional in git)
│   ├── mac-cleanup-3.0.0-arm64.tar.gz
│   ├── mac-cleanup-3.0.0-arm64.zip
│   ├── mac-cleanup-3.0.0-scripts.tar.gz
│   └── mac-cleanup-3.0.0-scripts.zip
│
└── old-versions/                  # Legacy Code (for reference, optional in git)
    ├── mac-cleanup-v2.sh.backup
    ├── mac-cleanup-v3.sh
    ├── mac-cleanup-v3-backup.sh
    ├── mac-cleanup-launcher.sh
    ├── macclean-updated
    └── mac-cleanup-README.md
```

## Key Improvements

### 1. **Clear Separation of Concerns**
   - Source code → `src/`
   - Build scripts → `scripts/`
   - Documentation → `docs/`
   - Build output → `build/`

### 2. **GitHub-Ready**
   - Clean root directory
   - Proper .gitignore
   - LICENSE and CONTRIBUTING files
   - Professional README

### 3. **Developer Friendly**
   - Easy to find source files
   - Clear build process
   - Development docs separated from user docs
   - Old versions preserved for reference

### 4. **Build Process**
   ```bash
   # Compile
   ./scripts/compile.sh
   
   # Output
   ./build/maclean
   ```

### 5. **Clean Git Repository**
   - Build artifacts ignored
   - Archives optional (can be ignored)
   - Old versions optional (can be ignored)
   - Focus on source code

## What Changed

### Before (Messy)
- Scripts scattered at root level
- Multiple duplicate distribution folders (dist, dist-scripts, dmg-contents)
- Documentation mixed with code
- Build artifacts at root
- Multiple script versions everywhere
- Hard to navigate

### After (Clean)
- Organized by purpose
- Single source of truth for each file
- Clear structure
- Easy to understand
- Ready for collaboration
- GitHub best practices

## Git Workflow

### For Version Control
```bash
# Initialize git (if not already)
git init

# Add files
git add .

# Commit
git commit -m "Initial commit with clean structure"

# Add remote
git remote add origin https://github.com/yourusername/MAClean.git

# Push
git push -u origin main
```

### What Gets Committed
✅ Source code (src/)
✅ Scripts (scripts/)
✅ Documentation (docs/)
✅ README, LICENSE, CONTRIBUTING
✅ .gitignore
❌ Build output (build/maclean)
❌ System files (.DS_Store)
⚠️ Archives (optional - you decide)
⚠️ Old versions (optional - you decide)

## Maintenance

### Adding New Features
1. Modify `src/mac-cleanup.sh`
2. Update `docs/RELEASE-NOTES.md`
3. Rebuild: `./scripts/compile.sh`
4. Test: `./build/maclean --report-only`
5. Commit changes

### Creating New Release
1. Update version in script
2. Build: `./scripts/compile.sh`
3. Create archive
4. Tag in git: `git tag v4.0.0`
5. Push: `git push --tags`

## Notes

- **archives/** can be gitignored if you use GitHub Releases
- **old-versions/** can be gitignored after you're confident with current version
- **build/** is always gitignored (except .gitkeep)
- Keep **src/** and **scripts/** clean and well-documented
