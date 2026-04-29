# Quick Start Guide - v4.0.0

## For First-Time Users

### 1. Run Interactive Cleanup (Recommended)
```bash
./maclean
```

**What happens:**
1. 🔍 Scans your Mac (10-30 seconds)
2. 📊 Shows detailed dashboard with breakdown
3. ✅ Asks for confirmation
4. 🧹 Cleans files
5. 📈 Shows final report with before/after

### 2. Or Preview Only (No Deletion)
```bash
./maclean --report-only
```

See exactly what would be cleaned without deleting anything.

### 3. Setup Automatic Cleanup (Optional)
```bash
./maclean --schedule
```

Choose weekly, daily, or monthly automatic cleanup.

---

## Common Use Cases

### Quick Cleanup (No Prompts)
```bash
# For automated scripts or scheduled jobs
./maclean --yes
```

### Regular Maintenance (Monthly)
```bash
# Interactive with confirmation
./maclean
```

### Before macOS Upgrade
```bash
# Deep clean to free maximum space
./maclean --aggressive
```

### Preview First, Then Decide
```bash
# 1. See the report
./maclean --report-only

# 2. Then run cleanup
./maclean
```

---

## The New User Experience

### Interactive Mode Flow

```
╔══════════════════════════════════════════╗
║     Mac Disk Space Cleanup v4.0.0        ║
╚══════════════════════════════════════════╝

🔍 Scanning...
[████████████████░░░░] 65% - Development tools

📊 DISK CLEANUP ANALYSIS REPORT

Total Cleanable Space: 8.4 GB

1. System & App Caches ........... 3.2 GB (38%)
2. Sandboxed App Data ............ 2.8 GB (33%)
3. Development Tools ............. 1.6 GB (19%)
4. Temporary Files ............... 800 MB (10%)

💾 Current: 145/200 GB (72%)
🎯 After:   137/200 GB (68%)

Do you want to proceed? [Y/n]: 
```

---

## Expected Results

### Typical Mac User
- **Freed:** 3-6 GB
- **Scan Time:** 10-20 seconds
- **Clean Time:** 2-3 minutes
- **Items:** 30-50 cleanable locations

### Developer Mac
- **Freed:** 5-10 GB
- **Scan Time:** 20-30 seconds
- **Clean Time:** 3-5 minutes
- **Items:** 50-80 cleanable locations

### Heavy User (Office + Dev + Media)
- **Freed:** 8-15 GB
- **Scan Time:** 30-45 seconds
- **Clean Time:** 5-7 minutes
- **Items:** 80-120 cleanable locations

---

## What Happens After Cleanup?

### First Launch of Apps
- Apps may take 2-3 seconds longer to launch
- Caches are rebuilt automatically
- Performance returns to normal immediately after

### Browsers
- Websites load fresh (no cached images)
- Login sessions preserved (cookies kept)
- Bookmarks and history intact

### Development Tools
- npm packages re-download when needed
- VS Code extensions may re-download
- Docker images preserved

---

## Safety Notes

✅ **Safe to run anytime** - Won't break your system  
✅ **No data loss** - Only removes regeneratable files  
✅ **Reversible** - Caches rebuild automatically  
✅ **Tested** - Used successfully on production Macs  

---

## Troubleshooting

### "Permission Denied"
```bash
# Some caches need sudo
sudo ./mac-cleanup.sh
```

### "Command not found"
```bash
# Make sure it's executable
chmod +x mac-cleanup.sh
```

### Want to Exclude Something?
Edit `mac-cleanup.sh` and comment out specific lines:
```bash
# clean_directory_contents "$HOME/Library/Caches/MyApp" "MyApp"
```

---

## Next Steps

1. ✅ Run cleanup monthly for best results
2. ✅ Schedule automatic cleanup (see README.md)
3. ✅ Share with other Mac users!

---

**Questions?** Check README.md for complete documentation.
