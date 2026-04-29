# Binary Distribution Guide

## Mac Disk Space Cleanup Tool - Compiled Binary Version

Version: 3.0.0  
Architecture: ARM64 (Apple Silicon) & x86_64 (Intel)  
Platform: macOS 10.14+

---

## 📦 What's Included

### Binary Executables

1. **mac-cleanup** (66 KB)
   - Main cleanup executable
   - Compiled from bash to native binary
   - No dependencies required
   - Runs standalone on any Mac

2. **verify-cleanup** (50 KB)
   - Verification tool
   - Checks cleanup results
   - Shows disk usage

### Installation Tools

3. **install.sh**
   - One-click installer
   - Installs to /usr/local/bin
   - System-wide access

4. **uninstall.sh**
   - Clean removal
   - Removes all installed files

### Documentation

- README.md - Complete guide
- QUICKSTART.md - Quick start
- RELEASE-NOTES.md - Version info

---

## 🚀 Installation Methods

### Method 1: Automatic Installer (Recommended)

```bash
# Extract the archive
tar -xzf mac-cleanup-3.0.0-arm64.tar.gz
cd dist

# Run installer
./install.sh

# Use from anywhere
mac-cleanup --help
```

### Method 2: Manual Installation

```bash
# Extract
tar -xzf mac-cleanup-3.0.0-arm64.tar.gz

# Copy binaries
sudo cp dist/bin/mac-cleanup /usr/local/bin/
sudo cp dist/bin/verify-cleanup /usr/local/bin/

# Set permissions
sudo chmod +x /usr/local/bin/mac-cleanup
sudo chmod +x /usr/local/bin/verify-cleanup
```

### Method 3: Portable (No Installation)

```bash
# Extract
tar -xzf mac-cleanup-3.0.0-arm64.tar.gz

# Run directly
./dist/bin/mac-cleanup --help
```

---

## 📋 Usage

### Basic Commands

```bash
# Show help
mac-cleanup --help

# Preview what will be cleaned (safe)
mac-cleanup --dry-run

# Run cleanup
mac-cleanup

# Deep clean (includes logs & old downloads)
mac-cleanup --aggressive

# Verify results
verify-cleanup
```

### Examples

```bash
# First time use - preview
mac-cleanup --dry-run

# Standard monthly cleanup
mac-cleanup

# Before macOS upgrade - deep clean
mac-cleanup --aggressive

# Check how much was freed
verify-cleanup
```

---

## 🔒 Security & Trust

### Binary Compilation

The binaries are compiled from open-source bash scripts using `shc` (Shell Script Compiler):

- **Source:** mac-cleanup.sh (included in source distribution)
- **Compiler:** shc v4.0.3
- **Platform:** macOS ARM64/x86_64
- **Verification:** Compare with source scripts

### What the Binary Does

The compiled binary performs the same operations as the script:

1. Scans for cleanable items
2. Shows what will be cleaned
3. Requests confirmation (unless --dry-run)
4. Cleans only safe, regeneratable files
5. Reports results

### Security Verification

```bash
# Check binary signature
codesign -dv mac-cleanup

# Verify it's a native executable
file mac-cleanup

# Compare behavior with source script
diff <(mac-cleanup --help) <(bash mac-cleanup.sh --help)
```

---

## 📊 Distribution Packages

### For End Users

**mac-cleanup-3.0.0-arm64.zip** (43 KB)
- Easy to download and extract
- Double-click install.sh
- Best for non-technical users

### For Developers

**mac-cleanup-3.0.0-arm64.tar.gz** (42 KB)
- Standard Unix format
- Smaller size
- CLI-friendly

### Architecture Support

- **ARM64** (Apple Silicon): M1, M2, M3 Macs
- **x86_64** (Intel): Intel-based Macs
- **Universal**: Works on both (if compiled universal)

---

## 🔄 Updates

### Checking for Updates

```bash
mac-cleanup --version
```

Current version: 3.0.0

### Upgrading

```bash
# Download new version
# Run uninstaller
./uninstall.sh

# Install new version
./install.sh
```

---

## 🗑️ Uninstallation

### Automatic Uninstall

```bash
cd dist
./uninstall.sh
```

### Manual Uninstall

```bash
sudo rm /usr/local/bin/mac-cleanup
sudo rm /usr/local/bin/verify-cleanup
```

---

## 🆚 Binary vs Script Comparison

| Aspect | Binary | Script |
|--------|--------|--------|
| Speed | Faster startup | Slight delay |
| Size | 66 KB | 19 KB |
| Dependencies | None | Bash (built-in) |
| Modification | Not possible | Editable |
| Trust | Needs verification | Readable source |
| Distribution | Single file | Requires bash |

### When to Use Binary

✅ Distribution to end users  
✅ App Store / Homebrew  
✅ Corporate deployment  
✅ Cleaner installation  
✅ Faster execution  

### When to Use Script

✅ Development  
✅ Customization needed  
✅ Source code review  
✅ Learning purposes  
✅ Maximum transparency  

---

## 🎯 Target Platforms

### Supported macOS Versions

- ✅ macOS 10.14 Mojave and later
- ✅ macOS 11 Big Sur
- ✅ macOS 12 Monterey
- ✅ macOS 13 Ventura
- ✅ macOS 14 Sonoma
- ✅ macOS 15+ (future versions)

### Architecture Support

- ✅ ARM64 (Apple Silicon)
- ✅ x86_64 (Intel)
- ✅ Universal Binary (both)

---

## 📦 Creating a DMG (For Developers)

```bash
# Create DMG
hdiutil create -volname "Mac Cleanup" -srcfolder dist/ \
  -ov -format UDZO mac-cleanup-3.0.0.dmg

# Result: Drag-and-drop installer DMG
```

---

## 🔧 Advanced Options

### Running Without Installation

```bash
# Extract anywhere
tar -xzf mac-cleanup-3.0.0-arm64.tar.gz

# Run from extraction folder
./dist/bin/mac-cleanup --dry-run
```

### Adding to PATH (Alternative)

```bash
# Add to ~/.zshrc or ~/.bashrc
export PATH="$PATH:/path/to/dist/bin"

# Reload shell
source ~/.zshrc
```

### Scheduled Execution

```bash
# Add to crontab for weekly cleanup
crontab -e

# Add line:
0 3 * * 0 /usr/local/bin/mac-cleanup
```

---

## 🐛 Troubleshooting

### "Permission Denied"

```bash
chmod +x mac-cleanup
```

### "Cannot be opened because the developer cannot be verified"

```bash
# Remove quarantine attribute
xattr -d com.apple.quarantine mac-cleanup
```

Or use System Settings → Privacy & Security → Allow

### "Command not found"

```bash
# Verify installation
which mac-cleanup

# Or use full path
/usr/local/bin/mac-cleanup
```

---

## 📞 Support

- Documentation: docs/README.md
- Quick Start: docs/QUICKSTART.md
- Release Notes: docs/RELEASE-NOTES.md
- Source Code: Available in source distribution

---

## 📜 License

MIT License - Free for personal and commercial use

---

## ✅ Verification Checklist

Before distribution:

- [ ] Binary runs without errors
- [ ] --help shows correct information
- [ ] --dry-run mode works
- [ ] Cleanup performs as expected
- [ ] Documentation is complete
- [ ] Installer works correctly
- [ ] Uninstaller removes all files
- [ ] Archive extracts properly

---

**Ready for distribution to Mac users worldwide!** 🚀
