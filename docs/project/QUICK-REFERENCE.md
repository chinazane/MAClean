# MAClean - Quick Reference Card

## 📂 Project Structure

```
src/          → Source code
scripts/      → Build & installation scripts
docs/         → Documentation
build/        → Compiled binaries (gitignored)
archives/     → Release archives
old-versions/ → Legacy code
```

## 🚀 Common Commands

### Development
```bash
# Run the cleanup script
./src/mac-cleanup.sh

# Run with options
./src/mac-cleanup.sh --report-only
./src/mac-cleanup.sh --yes
./src/mac-cleanup.sh --aggressive

# Verify cleanup
./src/verify-cleanup.sh
```

### Building
```bash
# Compile to binary
./scripts/compile.sh

# Output: build/maclean
./build/maclean
```

### Installation
```bash
# Install globally
sudo ./scripts/install-global.sh

# Use from anywhere
maclean
```

## 📝 GitHub Workflow

### Initial Setup
```bash
# Initialize git
git init

# Add files
git add .

# First commit
git commit -m "Initial commit: Clean project structure"

# Add remote (replace username)
git remote add origin https://github.com/yourusername/MAClean.git

# Push
git branch -M main
git push -u origin main
```

### Regular Updates
```bash
# Check status
git status

# Add changes
git add .

# Commit
git commit -m "Description of changes"

# Push
git push
```

### Creating Releases
```bash
# Tag a version
git tag -a v4.0.0 -m "Version 4.0.0"

# Push tags
git push --tags
```

## 📖 Documentation

- `README.md` - Main documentation
- `docs/QUICKSTART.md` - Quick start guide
- `docs/RELEASE-NOTES.md` - Version history
- `PROJECT-STRUCTURE.md` - Project organization
- `CONTRIBUTING.md` - Contribution guidelines
- `REORGANIZATION-SUMMARY.md` - What was changed

## 🔧 Maintenance

### Update Source Code
1. Edit `src/mac-cleanup.sh`
2. Test changes
3. Update `docs/RELEASE-NOTES.md`
4. Rebuild: `./scripts/compile.sh`
5. Commit and push

### Add New Script
1. Create in `scripts/` directory
2. Make executable: `chmod +x scripts/newscript.sh`
3. Update `PROJECT-STRUCTURE.md`
4. Commit

### Update Documentation
1. Edit files in `docs/`
2. Commit changes

## ⚠️ Important Notes

- **Never commit** build artifacts (build/maclean)
- **Always test** before committing
- **Update docs** when adding features
- **Use branches** for major changes
- **Tag releases** with version numbers

## 🎯 File Locations

| What | Where |
|------|-------|
| Main cleanup script | `src/mac-cleanup.sh` |
| Verification script | `src/verify-cleanup.sh` |
| Compilation script | `scripts/compile.sh` |
| Installation script | `scripts/install-global.sh` |
| Compiled binary | `build/maclean` |
| User docs | `docs/*.md` |
| Dev docs | `docs/development/*.md` |

## 🔍 Troubleshooting

### Permission Denied
```bash
chmod +x src/mac-cleanup.sh
chmod +x scripts/*.sh
```

### Git Not Initialized
```bash
git init
```

### Remote Already Exists
```bash
git remote remove origin
git remote add origin https://github.com/yourusername/MAClean.git
```

---

**Save this file for quick reference!**
