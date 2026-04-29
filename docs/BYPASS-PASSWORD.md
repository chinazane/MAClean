# How to Bypass Password Prompt in MAClean

## Why Does It Ask for Password?

The cleanup script uses `sudo` (superuser permissions) for only **2 operations**:

1. **System caches** (`/Library/Caches/`) - Line 136
2. **System logs** (`/Library/Logs/`) - Line 290 (aggressive mode only)

These are system-level directories that require admin privileges. However, **95% of cleanup happens without sudo** (user caches, app caches, etc.).

---

## 🚀 Solutions (Choose One)

### **Option 1: Use --dry-run Mode (No Password)**

The simplest way - preview what will be cleaned without actually deleting:

```bash
./src/mac-cleanup.sh --dry-run
```

This shows you everything that would be cleaned **without requiring password**.

---

### **Option 2: Disable Sudo Lines (Recommended)**

Run this script to automatically disable sudo operations:

```bash
./scripts/disable-sudo.sh
```

This will:
- ✅ Comment out the 2 sudo lines
- ✅ Save backup as `src/mac-cleanup.sh.backup`
- ✅ Script runs without password

**To restore original:**
```bash
mv src/mac-cleanup.sh.backup src/mac-cleanup.sh
```

---

### **Option 3: Manual Edit**

Edit `src/mac-cleanup.sh` and comment out these lines:

**Line 136:**
```bash
# sudo rm -rf /Library/Caches/* 2>/dev/null || true
```

**Line 290 (aggressive mode):**
```bash
# sudo rm -rf /Library/Logs/* 2>/dev/null || true
```

---

### **Option 4: Use Sudoers (Advanced)**

Add a sudoers rule to allow the script without password (RISKY):

```bash
# NOT RECOMMENDED - Security risk
sudo visudo
# Add this line:
# yourusername ALL=(ALL) NOPASSWD: /bin/rm -rf /Library/Caches/*, /bin/rm -rf /Library/Logs/*
```

⚠️ **Warning:** This is a security risk. Only use if you understand the implications.

---

## 📊 What You'll Miss Without Sudo

Skipping system caches typically means losing **~500MB - 1GB** of cleanup. You'll still clean:

✅ User caches (~2-4 GB)
✅ Browser caches (~1-2 GB)  
✅ App caches (~1-2 GB)
✅ Developer tools caches (~500MB+)
✅ Xcode artifacts
✅ Sandboxed app caches

**Total without sudo: Still 5-8 GB on most systems!**

---

## 🎯 Recommended Approach

**Best practice:** Run without password most of the time, occasionally run with sudo:

```bash
# Regular cleanup (no password)
./scripts/disable-sudo.sh
./src/mac-cleanup.sh

# Once per month (with password for deep clean)
mv src/mac-cleanup.sh.backup src/mac-cleanup.sh
sudo ./src/mac-cleanup.sh --aggressive
```

---

## 📝 Quick Commands

```bash
# 1. Disable sudo in script
./scripts/disable-sudo.sh

# 2. Run cleanup (no password needed)
./src/mac-cleanup.sh

# 3. Restore original script
mv src/mac-cleanup.sh.backup src/mac-cleanup.sh

# 4. Or just use dry-run mode
./src/mac-cleanup.sh --dry-run
```

---

## ⚡ Fastest Solution

Just use dry-run mode:

```bash
./src/mac-cleanup.sh --dry-run
```

Shows everything without asking for password!

---

## 🔒 Security Note

The sudo operations are:
- **Safe** - They only delete cache/log files
- **Minimal** - Only 2 operations
- **Optional** - You can skip them

System caches are regenerated automatically by macOS, so it's safe to clean them. However, you can get 90% of the cleanup benefit without touching system files at all.
