#!/bin/bash

# Mac Disk Space Cleanup Tool
# Comprehensive cleanup script for macOS systems
# Usage: ./mac-cleanup.sh [--dry-run] [--aggressive] [--with-sudo]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

DRY_RUN=false
AGGRESSIVE=false
WITH_SUDO=false
TOTAL_FREED=0

# Parse arguments
for arg in "$@"; do
    case $arg in
        --dry-run)
            DRY_RUN=true
            echo -e "${YELLOW}Running in DRY RUN mode - no files will be deleted${NC}"
            ;;
        --aggressive)
            AGGRESSIVE=true
            echo -e "${YELLOW}Running in AGGRESSIVE mode - will clean more aggressively${NC}"
            ;;
        --with-sudo)
            WITH_SUDO=true
            echo -e "${YELLOW}Running WITH SUDO - will clean system caches (may ask for password)${NC}"
            ;;
        --help)
            echo "Mac Disk Space Cleanup Tool"
            echo ""
            echo "Usage: $0 [options]"
            echo ""
            echo "Options:"
            echo "  --dry-run     Show what would be cleaned without deleting"
            echo "  --aggressive  More aggressive cleaning (includes logs, downloads, etc.)"
            echo "  --with-sudo   Enable system cache cleaning (requires password)"
            echo "  --help        Show this help message"
            echo ""
            echo "Examples:"
            echo "  $0                    # Clean user caches only (no password)"
            echo "  $0 --dry-run          # Preview what will be cleaned"
            echo "  $0 --with-sudo        # Deep clean including system caches"
            echo "  $0 --aggressive       # Aggressive clean (user level only)"
            echo "  $0 --aggressive --with-sudo  # Maximum cleanup with system caches"
            exit 0
            ;;
    esac
done

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Mac Disk Space Cleanup Tool${NC}"
echo -e "${BLUE}========================================${NC}\n"

# Function to calculate size
get_size() {
    if [ -e "$1" ]; then
        du -sh "$1" 2>/dev/null | awk '{print $1}'
    else
        echo "0B"
    fi
}

# Function to calculate size in bytes
get_size_bytes() {
    if [ -e "$1" ]; then
        du -sk "$1" 2>/dev/null | awk '{print $1}'
    else
        echo "0"
    fi
}

# Function to clean a path
clean_path() {
    local path="$1"
    local description="$2"

    if [ ! -e "$path" ]; then
        return
    fi

    local size=$(get_size "$path")
    local size_bytes=$(get_size_bytes "$path")

    if [ "$size_bytes" -gt 0 ]; then
        echo -e "${YELLOW}Cleaning: ${description}${NC}"
        echo -e "  Path: $path"
        echo -e "  Size: ${GREEN}$size${NC}"

        if [ "$DRY_RUN" = false ]; then
            rm -rf "$path" 2>/dev/null || echo -e "  ${RED}Failed to clean${NC}"
            TOTAL_FREED=$((TOTAL_FREED + size_bytes))
            echo -e "  ${GREEN}✓ Cleaned${NC}"
        else
            echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
        fi
        echo ""
    fi
}

# Function to empty a directory but keep it
clean_directory_contents() {
    local path="$1"
    local description="$2"

    if [ ! -d "$path" ]; then
        return
    fi

    local size=$(get_size "$path")
    local size_bytes=$(get_size_bytes "$path")

    if [ "$size_bytes" -gt 10 ]; then  # More than 10KB
        echo -e "${YELLOW}Cleaning: ${description}${NC}"
        echo -e "  Path: $path"
        echo -e "  Size: ${GREEN}$size${NC}"

        if [ "$DRY_RUN" = false ]; then
            rm -rf "$path"/* 2>/dev/null || true
            rm -rf "$path"/.[!.]* 2>/dev/null || true
            TOTAL_FREED=$((TOTAL_FREED + size_bytes))
            echo -e "  ${GREEN}✓ Cleaned${NC}"
        else
            echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
        fi
        echo ""
    fi
}

echo -e "${BLUE}═══ 1. System Caches ═══${NC}\n"

# User cache
clean_directory_contents "$HOME/Library/Caches" "User application caches"

# System cache (optional - requires sudo/password)
if [ -d "/Library/Caches" ]; then
    if [ "$WITH_SUDO" = true ]; then
        # User opted in to sudo operations
        echo -e "${YELLOW}Cleaning: System caches (requires password)${NC}"
        echo -e "  Path: /Library/Caches"
        size=$(get_size "/Library/Caches")
        echo -e "  Size: ${GREEN}$size${NC}"
        if [ "$DRY_RUN" = false ]; then
            sudo rm -rf /Library/Caches/* 2>/dev/null || true
            echo -e "  ${GREEN}✓ Cleaned${NC}"
        else
            echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
        fi
        echo ""
    else
        # Skipping sudo operations by default
        echo -e "${BLUE}ℹ Skipping: System caches (no password required)${NC}"
        echo -e "  Path: /Library/Caches"
        size=$(get_size "/Library/Caches")
        echo -e "  Size: ${YELLOW}$size (skipped)${NC}"
        echo -e "  ${BLUE}💡 To clean: run with --with-sudo flag${NC}"
        echo ""
    fi
fi

echo -e "${BLUE}═══ 2. Application-Specific Caches ═══${NC}\n"

# Browser caches
clean_directory_contents "$HOME/Library/Caches/Google/Chrome" "Chrome cache"
clean_directory_contents "$HOME/Library/Caches/com.google.Chrome" "Chrome app cache"
clean_directory_contents "$HOME/Library/Application Support/Google/Chrome/Default/Cache" "Chrome profile cache"
clean_directory_contents "$HOME/Library/Application Support/Google/Chrome/Default/Code Cache" "Chrome code cache"

clean_directory_contents "$HOME/Library/Caches/com.microsoft.edgemac" "Microsoft Edge cache"
clean_directory_contents "$HOME/Library/Caches/Firefox" "Firefox cache"
clean_directory_contents "$HOME/Library/Caches/com.apple.Safari" "Safari cache"

# Communication apps
clean_directory_contents "$HOME/Library/Caches/com.tencent.xinWeChat" "WeChat cache"
clean_directory_contents "$HOME/Library/Caches/com.tencent.WeChat" "WeChat cache (alt)"
clean_directory_contents "$HOME/Library/Caches/com.tencent.qq" "QQ cache"
clean_directory_contents "$HOME/Library/Caches/com.slack.Slack" "Slack cache"
clean_directory_contents "$HOME/Library/Application Support/Slack/Cache" "Slack app cache"
clean_directory_contents "$HOME/Library/Application Support/Slack/Code Cache" "Slack code cache"
clean_directory_contents "$HOME/Library/Caches/com.microsoft.teams" "Microsoft Teams cache"
clean_directory_contents "$HOME/Library/Caches/com.microsoft.teams2" "Microsoft Teams 2 cache"

# Development tools
clean_directory_contents "$HOME/Library/Caches/com.microsoft.VSCode" "VS Code cache"
clean_directory_contents "$HOME/Library/Caches/com.github.GitHubClient" "GitHub Desktop cache"
clean_directory_contents "$HOME/Library/Caches/CocoaPods" "CocoaPods cache"

# Other apps
clean_directory_contents "$HOME/Library/Caches/com.spotify.client" "Spotify cache"
clean_directory_contents "$HOME/Library/Caches/zoom.us" "Zoom cache"
clean_directory_contents "$HOME/Library/Caches/Adobe" "Adobe cache"
clean_directory_contents "$HOME/Library/Caches/com.apple.dt.Xcode" "Xcode cache"

echo -e "${BLUE}═══ 2a. Sandboxed Application Caches (Containers) ═══${NC}\n"

# Sandboxed app caches in ~/Library/Containers
if [ -d "$HOME/Library/Containers" ]; then
    # Apple system services
    clean_directory_contents "$HOME/Library/Containers/com.apple.mediaanalysisd/Data/Library/Caches" "Media Analysis cache"
    clean_directory_contents "$HOME/Library/Containers/com.apple.photoanalysisd/Data/Library/Caches" "Photo Analysis cache"
    clean_directory_contents "$HOME/Library/Containers/com.apple.photolibraryd/Data/Library/Caches" "Photo Library cache"
    clean_directory_contents "$HOME/Library/Containers/com.apple.wallpaper.agent/Data/Library/Caches" "Wallpaper cache"
    clean_directory_contents "$HOME/Library/Containers/com.apple.geod/Data/Library/Caches" "GeoServices cache"

    # Microsoft Office apps
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.Word/Data/Library/Caches" "Microsoft Word cache"
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.Excel/Data/Library/Caches" "Microsoft Excel cache"
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.Outlook/Data/Library/Caches" "Microsoft Outlook cache"
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.PowerPoint/Data/Library/Caches" "Microsoft PowerPoint cache"
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.teams2/Data/Library/Caches" "Microsoft Teams 2 cache"
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.teams2.agent/Data/Library/Caches" "Teams 2 agent cache"
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.OneDrive.FileProvider/Data/Library/Caches" "OneDrive cache"
    clean_directory_contents "$HOME/Library/Containers/com.microsoft.CompanyPortalMac.ssoextension/Data/Library/Caches" "Company Portal cache"

    # WeChat
    clean_directory_contents "$HOME/Library/Containers/com.tencent.xinWeChat/Data/Library/Caches" "WeChat (sandboxed) cache"

    # Other apps
    clean_directory_contents "$HOME/Library/Containers/com.youdao.YoudaoDict/Data/Library/Caches" "Youdao Dict cache"
fi

echo -e "${BLUE}═══ 2b. Application Support Caches ═══${NC}\n"

# VS Code and related
clean_directory_contents "$HOME/Library/Application Support/Code/Cache" "VS Code cache"
clean_directory_contents "$HOME/Library/Application Support/Code/CachedData" "VS Code cached data"
clean_directory_contents "$HOME/Library/Application Support/Code/CachedExtensionVSIXs" "VS Code cached extensions"
clean_directory_contents "$HOME/Library/Application Support/Code/Code Cache" "VS Code code cache"
clean_directory_contents "$HOME/Library/Application Support/Code - Insiders/Cache" "VS Code Insiders cache"
clean_directory_contents "$HOME/Library/Application Support/Code - Insiders/CachedData" "VS Code Insiders cached data"
clean_directory_contents "$HOME/Library/Application Support/Code - Insiders/CachedExtensionVSIXs" "VS Code Insiders extensions"

# Claude
clean_directory_contents "$HOME/Library/Application Support/Claude/Cache" "Claude cache"
clean_directory_contents "$HOME/Library/Application Support/Claude/Code Cache" "Claude code cache"

# Microsoft Edge Application Support
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/Default/Cache" "Edge Default profile cache"
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/Default/Code Cache" "Edge code cache"
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/Default/Service Worker" "Edge service workers"
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/Profile 1/Cache" "Edge Profile 1 cache"
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/Profile 1/Code Cache" "Edge Profile 1 code cache"
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/ShaderCache" "Edge shader cache"
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/GrShaderCache" "Edge graphics shader cache"
clean_directory_contents "$HOME/Library/Application Support/Microsoft Edge/GraphiteDawnCache" "Edge Graphite cache"

# Other apps
clean_directory_contents "$HOME/Library/Application Support/obsidian/Cache" "Obsidian cache"
clean_directory_contents "$HOME/Library/Application Support/obsidian/Code Cache" "Obsidian code cache"

echo -e "${BLUE}═══ 3. Temporary Files ═══${NC}\n"

# System temp
clean_directory_contents "/tmp" "System temporary files"
clean_directory_contents "$TMPDIR" "User temporary files"

# Application temp files
clean_directory_contents "$HOME/Library/Application Support/CrashReporter" "Crash reports"

echo -e "${BLUE}═══ 4. Application Logs ═══${NC}\n"

# Microsoft Office and related app logs in Containers (safe to clean)
clean_directory_contents "$HOME/Library/Containers/com.microsoft.Outlook/Data/Library/Logs" "Outlook logs"
clean_directory_contents "$HOME/Library/Containers/com.microsoft.Word/Data/Library/Logs" "Word logs"
clean_directory_contents "$HOME/Library/Containers/com.microsoft.Excel/Data/Library/Logs" "Excel logs"
clean_directory_contents "$HOME/Library/Containers/com.microsoft.PowerPoint/Data/Library/Logs" "PowerPoint logs"
clean_directory_contents "$HOME/Library/Containers/com.microsoft.teams2/Data/Library/Logs" "Teams 2 logs"
clean_directory_contents "$HOME/Library/Containers/com.microsoft.globalsecureaccess/Data/Library/Logs" "Global Secure Access logs"
clean_directory_contents "$HOME/Library/Containers/com.microsoft.OneDrive.FileProvider/Data/Library/Logs" "OneDrive logs"

# Application logs in ~/Library/Logs (safe to clean)
clean_directory_contents "$HOME/Library/Logs/OneDrive" "OneDrive logs"
clean_directory_contents "$HOME/Library/Logs/Microsoft" "Microsoft logs"
clean_directory_contents "$HOME/Library/Logs/PaloAltoNetworks" "PaloAltoNetworks logs"
clean_directory_contents "$HOME/Library/Logs/DiagnosticReports" "Diagnostic reports"
clean_directory_contents "$HOME/Library/Logs/Claude" "Claude logs"
clean_directory_contents "$HOME/Library/Logs/CrashReporter" "Crash reporter logs"

# VS Code logs
clean_directory_contents "$HOME/Library/Application Support/Code/logs" "VS Code logs"
clean_directory_contents "$HOME/Library/Application Support/Code - Insiders/logs" "VS Code Insiders logs"

echo -e "${BLUE}═══ 4b. System Logs (Aggressive Only) ═══${NC}\n"

if [ "$AGGRESSIVE" = true ]; then
    # Clean remaining user logs
    if [ -d "$HOME/Library/Logs" ]; then
        echo -e "${YELLOW}Cleaning: Remaining user logs${NC}"
        remaining_logs=$(find "$HOME/Library/Logs" -type f 2>/dev/null | wc -l | tr -d ' ')
        if [ "$remaining_logs" -gt 0 ]; then
            size=$(get_size "$HOME/Library/Logs")
            echo -e "  Files: $remaining_logs, Size: ${GREEN}$size${NC}"
            if [ "$DRY_RUN" = false ]; then
                rm -rf "$HOME/Library/Logs"/* 2>/dev/null || true
                echo -e "  ${GREEN}✓ Cleaned${NC}"
            else
                echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
            fi
        fi
        echo ""
    fi

    # System logs (optional - requires sudo/password)
    if [ -d "/Library/Logs" ]; then
        if [ "$WITH_SUDO" = true ]; then
            # User opted in to sudo operations
            echo -e "${YELLOW}Cleaning: System logs (requires password)${NC}"
            echo -e "  Path: /Library/Logs"
            size=$(get_size "/Library/Logs")
            echo -e "  Size: ${GREEN}$size${NC}"
            if [ "$DRY_RUN" = false ]; then
                sudo rm -rf /Library/Logs/* 2>/dev/null || true
                echo -e "  ${GREEN}✓ Cleaned${NC}"
            else
                echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
            fi
            echo ""
        else
            # Skipping sudo operations by default
            echo -e "${BLUE}ℹ Skipping: System logs (no password required)${NC}"
            echo -e "  Path: /Library/Logs"
            size=$(get_size "/Library/Logs")
            echo -e "  Size: ${YELLOW}$size (skipped)${NC}"
            echo -e "  ${BLUE}💡 To clean: run with --with-sudo flag${NC}"
            echo ""
        fi
    fi
else
    echo -e "${BLUE}Skipping system-wide logs (use --aggressive to clean)${NC}\n"
fi

echo -e "${BLUE}═══ 5. Trash ═══${NC}\n"

trash_size=$(get_size "$HOME/.Trash")
trash_bytes=$(get_size_bytes "$HOME/.Trash")
echo -e "${YELLOW}Emptying Trash${NC}"
echo -e "  Size: ${GREEN}$trash_size${NC}"
if [ "$DRY_RUN" = false ]; then
    rm -rf "$HOME/.Trash"/* 2>/dev/null || true
    TOTAL_FREED=$((TOTAL_FREED + trash_bytes))
    echo -e "  ${GREEN}✓ Emptied${NC}"
else
    echo -e "  ${BLUE}[DRY RUN] Would empty${NC}"
fi
echo ""

echo -e "${BLUE}═══ 6. Downloads (Old Files) ═══${NC}\n"

if [ "$AGGRESSIVE" = true ]; then
    if [ -d "$HOME/Downloads" ]; then
        echo -e "${YELLOW}Finding old downloads (>90 days)${NC}"
        old_downloads=$(find "$HOME/Downloads" -type f -mtime +90 2>/dev/null | wc -l | tr -d ' ')
        if [ "$old_downloads" -gt 0 ]; then
            echo -e "  Found: ${GREEN}$old_downloads files${NC}"
            if [ "$DRY_RUN" = false ]; then
                find "$HOME/Downloads" -type f -mtime +90 -delete 2>/dev/null || true
                echo -e "  ${GREEN}✓ Cleaned${NC}"
            else
                echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
            fi
        else
            echo -e "  No old downloads found"
        fi
        echo ""
    fi
else
    echo -e "${BLUE}Skipping old downloads (use --aggressive to clean)${NC}\n"
fi

echo -e "${BLUE}═══ 7. Development Artifacts ═══${NC}\n"

# Homebrew cleanup
if command -v brew &> /dev/null; then
    echo -e "${YELLOW}Cleaning Homebrew cache${NC}"
    if [ "$DRY_RUN" = false ]; then
        # Skip auto-update and run quietly
        HOMEBREW_NO_AUTO_UPDATE=1 brew cleanup -s >/dev/null 2>&1 || true
        rm -rf "$(brew --cache)" 2>/dev/null || true
        echo -e "  ${GREEN}✓ Cleaned${NC}"
    else
        echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
    fi
    echo ""
fi

# npm cache
if command -v npm &> /dev/null; then
    echo -e "${YELLOW}Cleaning npm cache${NC}"
    npm_cache_size=$(get_size "$HOME/.npm")
    echo -e "  Size: ${GREEN}$npm_cache_size${NC}"
    if [ "$DRY_RUN" = false ]; then
        npm cache clean --force >/dev/null 2>&1 || true
        echo -e "  ${GREEN}✓ Cleaned${NC}"
    else
        echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
    fi
    echo ""
fi

# yarn cache
if command -v yarn &> /dev/null; then
    echo -e "${YELLOW}Cleaning Yarn cache${NC}"
    yarn_cache_size=$(get_size "$(yarn cache dir 2>/dev/null)")
    echo -e "  Size: ${GREEN}$yarn_cache_size${NC}"
    if [ "$DRY_RUN" = false ]; then
        yarn cache clean 2>/dev/null || true
        echo -e "  ${GREEN}✓ Cleaned${NC}"
    else
        echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
    fi
    echo ""
fi

# pip cache
if command -v pip3 &> /dev/null; then
    echo -e "${YELLOW}Cleaning pip cache${NC}"
    pip_cache_size=$(get_size "$HOME/Library/Caches/pip")
    echo -e "  Size: ${GREEN}$pip_cache_size${NC}"
    if [ "$DRY_RUN" = false ]; then
        pip3 cache purge >/dev/null 2>&1 || true
        echo -e "  ${GREEN}✓ Cleaned${NC}"
    else
        echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
    fi
    echo ""
fi

# Docker cleanup
if command -v docker &> /dev/null; then
    echo -e "${YELLOW}Cleaning Docker (unused images, containers, volumes)${NC}"
    if [ "$DRY_RUN" = false ]; then
        docker system prune -af --volumes 2>/dev/null || true
        echo -e "  ${GREEN}✓ Cleaned${NC}"
    else
        echo -e "  ${BLUE}[DRY RUN] Would clean${NC}"
    fi
    echo ""
fi

echo -e "${BLUE}═══ 8. Xcode Derived Data ═══${NC}\n"

if [ -d "$HOME/Library/Developer/Xcode/DerivedData" ]; then
    clean_directory_contents "$HOME/Library/Developer/Xcode/DerivedData" "Xcode derived data"
    clean_directory_contents "$HOME/Library/Developer/Xcode/Archives" "Xcode archives"
    clean_directory_contents "$HOME/Library/Developer/CoreSimulator/Caches" "iOS Simulator caches"
fi

echo -e "${BLUE}═══ 9. Mail Attachments & Downloads ═══${NC}\n"

if [ "$AGGRESSIVE" = true ]; then
    clean_directory_contents "$HOME/Library/Mail/V*/MailData/Envelope Index" "Mail envelope index"
    clean_directory_contents "$HOME/Library/Containers/com.apple.mail/Data/Library/Mail Downloads" "Mail downloads"
else
    echo -e "${BLUE}Skipping mail data (use --aggressive to clean)${NC}\n"
fi

echo -e "${BLUE}═══ 10. iOS/iPadOS Backups ═══${NC}\n"

if [ -d "$HOME/Library/Application Support/MobileSync/Backup" ]; then
    backup_size=$(get_size "$HOME/Library/Application Support/MobileSync/Backup")
    echo -e "${YELLOW}iOS Backups found${NC}"
    echo -e "  Size: ${GREEN}$backup_size${NC}"
    echo -e "  ${BLUE}Keeping backups (manually delete if needed)${NC}\n"
fi

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Summary${NC}"
echo -e "${BLUE}========================================${NC}\n"

# Show before/after disk usage
echo -e "${GREEN}Disk Usage:${NC}"
df -h / | grep -v Filesystem

echo ""
if [ "$DRY_RUN" = false ]; then
    freed_gb=$(echo "scale=2; $TOTAL_FREED/1024/1024" | bc)
    echo -e "${GREEN}Total Space Freed: ~${freed_gb} GB${NC}"
else
    echo -e "${BLUE}DRY RUN completed - no files were deleted${NC}"
    echo -e "${BLUE}Run without --dry-run to actually clean files${NC}"
fi

echo ""
echo -e "${YELLOW}Additional Manual Cleanup Suggestions:${NC}"
echo "  • Check ~/Downloads for large files: du -sh ~/Downloads/*"
echo "  • Check ~/Desktop for old files: du -sh ~/Desktop/*"
echo "  • Review large applications: ls -lhS /Applications"
echo "  • Check for duplicate files: consider using fdupes or similar tools"
echo "  • Clear browser history and cookies manually"
echo "  • Remove old iOS backups: ~/Library/Application Support/MobileSync/Backup"
echo ""
echo -e "${GREEN}Cleanup complete!${NC}"
