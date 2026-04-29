# Mac Disk Space Cleanup Tool

**A comprehensive, free, open-source disk cleanup utility for macOS with professional UX**

Version: 4.0.0 | License: MIT

---

## 🎯 Overview

This tool safely removes gigabytes of unnecessary caches, logs, and temporary files from your Mac without touching any user data. It matches or exceeds commercial cleanup tools like CleanMyMac - completely free!

**NEW in v4.0:** 
- 🔍 **Pre-scan analysis** - See what will be cleaned before any deletion
- 📊 **Interactive dashboard** - Detailed breakdown by category with percentages
- ✅ **User confirmation** - Explicit approval required before cleanup
- 📈 **Final report** - Before/after comparison with space freed
- ⏰ **Built-in scheduler** - Automatic periodic cleanup

**Typical results:** 5-10 GB freed on most systems

---

## ✨ Key Features

- ✅ **Intelligent** - Scan and analyze before cleaning
- ✅ **Comprehensive** - Cleans 50+ locations across macOS
- ✅ **Safe** - Never touches user documents or settings
- ✅ **Transparent** - Detailed reports and confirmation required
- ✅ **Flexible** - Preview mode, auto mode, and aggressive options
- ✅ **Automated** - Built-in scheduling for hands-free maintenance
- ✅ **Production-ready** - Works on all macOS versions
- ✅ **Free** - No subscription, no ads, no tracking

---

## 🚀 Quick Start

```bash
# 1. Clone the repository
git clone https://github.com/yourusername/MAClean.git
cd MAClean

# 2. Run the cleanup script directly
./src/mac-cleanup.sh

# Or build the binary first
./scripts/compile.sh
./build/maclean

# 3. Preview what will be cleaned without doing anything
./build/maclean --report-only

# 4. For automated cleanup
./build/maclean --yes

# 5. Setup weekly automatic cleanup
./build/maclean --schedule
```

---

## 🎬 User Experience Flow

### What Happens When You Run `./maclean`:

```
1. SCAN PHASE (10-30 seconds)
   └─ Analyzes all 50+ cleanup locations
   └─ Calculates sizes without deleting anything
   └─ Progress bar shows current section

2. REVIEW DASHBOARD
   └─ Shows total cleanable space (e.g., 8.4 GB)
   └─ Breaks down by category with percentages
   └─ Displays current vs. projected disk usage
   └─ Visual progress bars

3. USER CONFIRMATION
   └─ Asks: "Do you want to proceed? [Y/n]"
   └─ Shows summary of what will be affected
   └─ Safety reminders (user data won't be touched)

4. CLEANING PHASE (1-3 minutes)
   └─ Progress bar shows real-time status
   └─ Displays current category being cleaned
   └─ Shows space freed incrementally

5. FINAL REPORT
   └─ Before/after disk usage comparison
   └─ Detailed breakdown of what was cleaned
   └─ Actual space freed
   └─ Personalized recommendations
   └─ Next steps
```

---

## 📋 What Gets Cleaned

### Standard Mode (Recommended)

✅ **System & Application Caches** (~2-4 GB)
- User caches (`~/Library/Caches`)
- System caches (`/Library/Caches`)
- Browser caches (Chrome, Edge, Safari, Firefox)

✅ **Sandboxed App Caches & Logs** (~1-2 GB)
- `~/Library/Containers/*/Data/Library/Caches`
- `~/Library/Containers/*/Data/Library/Logs`
- Microsoft Office (Word, Excel, Outlook, Teams)
- Apple services (Media Analysis, Photo Analysis)

✅ **Application Support Caches** (~500 MB - 1 GB)
- VS Code cached extensions
- Electron app caches
- Claude, Obsidian, and other apps

✅ **Development Tools** (~500 MB+)
- npm cache
- Homebrew cache
- pip cache
- Docker unused images/containers
- Yarn cache (if installed)

✅ **Xcode Artifacts** (varies)
- DerivedData
- Archives
- iOS Simulator caches

✅ **Other**
- Temporary files
- Trash
- Crash reports

### Aggressive Mode (`--aggressive`)

Everything above **PLUS**:
- All system logs
- Downloads older than 90 days
- Mail cache and downloads

### Never Touched

❌ User documents and files  
❌ Application settings and preferences  
❌ Photos, Music, Videos  
❌ Recent downloads (< 90 days)  
❌ iOS/iPadOS backups  

---

## 📖 Usage

### Command Line Options

```bash
./src/mac-cleanup.sh [options]
```

| Option | Description |
|--------|-------------|
| *(none)* | Clean user caches only - **NO PASSWORD REQUIRED** ✨ |
| `--dry-run` | Preview what will be cleaned without deleting |
| `--aggressive` | More aggressive user-level cleaning |
| `--with-sudo` | Enable system cache cleaning (will ask for password) |
| `--help` | Show help message |

### Examples

```bash
# Clean user caches (NO PASSWORD - Recommended)
./src/mac-cleanup.sh

# Preview what will be cleaned (NO PASSWORD)
./src/mac-cleanup.sh --dry-run

# Aggressive user-level cleaning (NO PASSWORD)
./src/mac-cleanup.sh --aggressive

# Deep clean including system caches (ASKS PASSWORD)
./src/mac-cleanup.sh --with-sudo

# Maximum cleanup (ASKS PASSWORD)
./src/mac-cleanup.sh --aggressive --with-sudo
```

### 🔓 Password-Free by Default!

**NEW:** The script now runs **without requiring a password** by default!

- ✅ Cleans 5-8 GB of user-level caches
- ✅ No password prompts
- ✅ Safer (doesn't touch system files)
- ✅ Can be automated easily

System caches (~500MB-1GB) are skipped by default. Use `--with-sudo` flag if you want to clean them.

See `docs/PASSWORD-FREE-OPTIMIZATION.md` for details.

---

## ⏰ Automatic Scheduled Cleanup

The tool now includes built-in scheduler support using macOS launchd:

```bash
# Interactive setup
./maclean --schedule

# Choose frequency:
# 1) Daily (3:00 AM)
# 2) Weekly (Sunday 3:00 AM)  ← Recommended
# 3) Monthly (1st day, 3:00 AM)

# Check status
./maclean --status

# Remove schedule
./maclean --unschedule
```

**Benefits:**
- Runs automatically in the background
- Logs saved to `/tmp/maclean.log`
- No user interaction required
- Keeps your Mac clean effortlessly

---

## 🛡️ Safety Features

1. **Dry-run mode** - Preview before any deletion
2. **Explicit confirmation** - Never deletes without showing what
3. **Non-destructive** - Only removes regeneratable files
4. **Detailed logging** - See exactly what was cleaned
5. **Size reporting** - Know how much space you're freeing

---

## 📊 Coverage Comparison

| Feature | CleanMyMac | Our Tool | Cost |
|---------|------------|----------|------|
| App Caches | ✓ | ✅ Full | Free |
| App Logs | ✓ | ✅ Full | Free |
| Sandboxed Apps | ✓ | ✅ Full | Free |
| Browser Caches | ✓ | ✅ All major | Free |
| System Caches | ✓ | ✅ Complete | Free |
| Dev Tools | Partial | ✅ Comprehensive | Free |
| Xcode | ✓ | ✅ Full | Free |
| **Price** | **$34.95/yr** | **FREE** | **$0** |

---

## 🔧 Installation

### Option 1: Direct Use (Recommended)
```bash
# Clone the repository
git clone https://github.com/yourusername/MAClean.git
cd MAClean

# Run the script directly
chmod +x src/mac-cleanup.sh
./src/mac-cleanup.sh
```

### Option 2: Install Globally
```bash
# Use the installation script
sudo ./scripts/install-global.sh

# Then run from anywhere:
maclean
maclean --report-only
```

### Option 3: Build Binary
```bash
# Compile the script into a binary
./scripts/compile.sh

# Binary will be in build/maclean
./build/maclean
```

---

## 📁 Project Structure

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
│   ├── QUICKSTART.md        # Quick start guide
│   ├── RELEASE-NOTES.md     # Release notes
│   └── development/         # Development docs
└── build/                   # Build output (after compilation)
    └── maclean              # Compiled binary
```

---

## ⏰ Schedule Automatic Cleanup

### Option 1: Cron (Weekly Cleanup)

```bash
# Edit crontab
crontab -e

# Add this line for Sunday 3am cleanup:
0 3 * * 0 /path/to/mac-cleanup.sh
```

### Option 2: Launchd (macOS Native)

Create `~/Library/LaunchAgents/com.user.mac-cleanup.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" 
  "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.mac-cleanup</string>
    <key>ProgramArguments</key>
    <array>
        <string>/path/to/mac-cleanup.sh</string>
    </array>
    <key>StartCalendarInterval</key>
    <dict>
        <key>Weekday</key>
        <integer>0</integer>
        <key>Hour</key>
        <integer>3</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>
</dict>
</plist>
```

Then load it:
```bash
launchctl load ~/Library/LaunchAgents/com.user.mac-cleanup.plist
```

---

## 🔍 Technical Details

### Why This Tool Is Comprehensive

Modern macOS apps are **sandboxed** for security. This means caches/logs are scattered across multiple locations:

1. **Traditional caches**: `~/Library/Caches/[app]`
2. **Sandboxed caches**: `~/Library/Containers/[app]/Data/Library/Caches`
3. **Sandboxed logs**: `~/Library/Containers/[app]/Data/Library/Logs`
4. **App Support**: `~/Library/Application Support/[app]/Cache*`
5. **User logs**: `~/Library/Logs/[app]`

**Most cleanup scripts only check location #1!**

Our tool systematically checks **all 5 locations**, which is why it finds 5-10 GB while simple scripts find only 1-2 GB.

### What Makes Caches "Safe" to Delete?

✅ **Application caches** - Apps recreate automatically  
✅ **Browser caches** - Websites reload fresh  
✅ **Code caches** - Electron apps regenerate  
✅ **Shader caches** - Graphics regenerate on first use  
✅ **Extension caches** - Re-downloaded when needed  
✅ **Logs** - Historical data, not needed for operation  

---

## 💡 Pro Tips

### Find Large Files Manually
```bash
# Top 20 largest files in home directory
find ~ -type f -size +100M 2>/dev/null | xargs du -sh | sort -hr | head -20

# Large downloads
du -sh ~/Downloads/* | sort -hr | head -20

# Large applications
du -sh /Applications/* | sort -hr | head -20
```

### Check Node Modules (Developers)
```bash
find ~ -name "node_modules" -type d -prune 2>/dev/null | \
  while read dir; do du -sh "$dir"; done | sort -hr | head -10
```

### Docker Cleanup (Developers)
```bash
docker system df
docker system prune -af --volumes
```

---

## 🆘 Troubleshooting

### Permission Denied

Some system caches require sudo:
```bash
sudo ./mac-cleanup.sh
```

### Apps Slow After Cleanup

**Normal!** Apps rebuild caches on first launch. Performance returns after initial use.

### Exclude Specific Apps

Edit the script and comment out specific lines:
```bash
# clean_directory_contents "$HOME/Library/Caches/com.app.id" "App name"
```

---

## 📈 Changelog

### v3.0.0 (Current)
- ✨ Added comprehensive sandboxed app support
- ✨ Added application log cleaning
- ✨ Improved coverage by 2-3 GB
- ✨ Better error handling
- ✨ Production-ready for all Mac users

### v2.0.0
- Added sandboxed app cache cleaning
- Added Application Support cache cleaning
- VS Code extension cache support

### v1.0.0
- Initial release
- Basic cache and temp file cleaning

---

## 🤝 Contributing

Contributions welcome! This tool is designed to be:
- **Simple** - Easy to understand bash script
- **Safe** - Never touches user data
- **Comprehensive** - Finds all cleanable items
- **Portable** - Works on any Mac

---

## 📜 License

MIT License - Free for personal and commercial use

---

## ⭐ Why Choose This Over Commercial Tools?

| Aspect | Commercial Tools | This Tool |
|--------|------------------|-----------|
| Cost | $30-50/year | Free forever |
| Privacy | May collect data | No tracking |
| Transparency | Closed source | Open source |
| Updates | Paid subscription | Free updates |
| Coverage | Good | Excellent |
| Customization | Limited | Full control |

---

## 📞 Support

- **Issues**: Open an issue on GitHub
- **Questions**: Check the troubleshooting section
- **Updates**: Watch the repository for new versions

---

## 🎁 Bonus: Verification Script

Use `verify-cleanup.sh` to check cleanup results:

```bash
./verify-cleanup.sh
```

Shows:
- Current disk usage
- Remaining cache sizes
- Top remaining logs
- Cleanup confirmation

---

**Made with ❤️ for the Mac community**

*No ads. No tracking. No subscription. Just a better Mac.*
