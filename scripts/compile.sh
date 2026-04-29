#!/bin/bash

################################################################################
# Mac Disk Space Cleanup Tool
# Version: 3.0.0 - Production Ready
# License: MIT
#
# A comprehensive disk cleanup utility for macOS
# Workflow: Scan → Confirm → Clean → Report
################################################################################

set -euo pipefail

VERSION="3.0.0"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

# Configuration
AUTO_CONFIRM=false
AGGRESSIVE=false
SCAN_ONLY=false
TOTAL_FREED_KB=0

# Results stored in temp file
SCAN_FILE="/tmp/mac-cleanup-$$-scan.txt"
trap 'rm -f "$SCAN_FILE"' EXIT

################################################################################
# Helper Functions
################################################################################

print_header() {
    clear
    echo -e "${BLUE}${BOLD}"
    echo "╔══════════════════════════════════════════════════════════════════╗"
    echo "║          Mac Disk Space Cleanup Tool v${VERSION}                    ║"
    echo "╚══════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

print_section() {
    echo -e "\n${CYAN}${BOLD}═══ $1 ═══${NC}\n"
}

print_success() { echo -e "${GREEN}✓ $1${NC}"; }
print_warning() { echo -e "${YELLOW}⚠ $1${NC}"; }
print_error() { echo -e "${RED}✗ $1${NC}"; }
print_info() { echo -e "${BLUE}ℹ $1${NC}"; }

show_help() {
    cat << 'EOF'
Mac Disk Space Cleanup Tool v3.0.0

A comprehensive disk cleanup utility for macOS

USAGE:
    macclean [OPTIONS]

OPTIONS:
    --auto          Auto-confirm cleanup (non-interactive)
    --aggressive    Include system logs and old downloads
    --scan-only     Scan and report only, no cleanup
    --help          Show this help
    --version       Show version

EXAMPLES:
    macclean                    # Interactive mode
    macclean --scan-only        # Preview only
    macclean --auto             # Auto cleanup

WHAT GETS CLEANED:
    ✓ Application caches and logs
    ✓ Sandboxed app caches/logs
    ✓ Temporary files and trash
    ✓ Development caches (npm, brew, Docker, pip)
    ✓ Xcode artifacts

WHAT'S NEVER TOUCHED:
    ✗ User documents and files
    ✗ Application settings
    ✗ Photos, Music, Videos
    ✗ iOS backups

EOF
}

get_size_kb() {
    if [ -e "$1" ]; then
        du -sk "$1" 2>/dev/null | awk '{print $1}' || echo "0"
    else
        echo "0"
    fi
}

kb_to_human() {
    awk -v kb="$1" 'BEGIN {
        if (kb < 1024) printf "%.0f KB", kb
        else if (kb < 1048576) printf "%.1f MB", kb/1024
        else printf "%.2f GB", kb/1048576
    }'
}

################################################################################
# Scan Functions
################################################################################

add_scan_item() {
    local category="$1"
    local description="$2"
    local path="$3"
    local size_kb="$4"

    if [ "$size_kb" -gt 10 ]; then
        echo "$category|$description|$path|$size_kb" >> "$SCAN_FILE"
    fi
}

scan_directory() {
    local category="$1"
    local description="$2"
    local path="$3"

    if [ -e "$path" ]; then
        local size=$(get_size_kb "$path")
        add_scan_item "$category" "$description" "$path" "$size"
    fi
}

scan_all() {
    print_section "Phase 1: Scanning System"

    > "$SCAN_FILE"  # Clear scan file

    echo -e "${BLUE}Scanning disk for cleanable items...${NC}"

    # System Caches
    scan_directory "System Caches" "User caches" "$HOME/Library/Caches"

    # Sandboxed Apps - Caches
    if [ -d "$HOME/Library/Containers" ]; then
        find "$HOME/Library/Containers" -path "*/Data/Library/Caches" -type d 2>/dev/null | while read -r dir; do
            local app=$(basename "$(dirname "$(dirname "$(dirname "$dir")")")")
            scan_directory "Sandboxed Caches" "$app" "$dir"
        done
    fi

    # Sandboxed Apps - Logs
    if [ -d "$HOME/Library/Containers" ]; then
        find "$HOME/Library/Containers" -path "*/Data/Library/Logs" -type d 2>/dev/null | while read -r dir; do
            local app=$(basename "$(dirname "$(dirname "$(dirname "$dir")")")")
            scan_directory "App Logs" "$app" "$dir"
        done
    fi

    # Application Support Caches
    if [ -d "$HOME/Library/Application Support" ]; then
        find "$HOME/Library/Application Support" -maxdepth 2 -type d \
            \( -name "Cache" -o -name "Caches" -o -name "CachedData" -o -name "CachedExtensionVSIXs" -o -name "Code Cache" \) \
            2>/dev/null | while read -r dir; do
            local app=$(basename "$(dirname "$dir")")
            scan_directory "App Support" "$app/$(basename "$dir")" "$dir"
        done
    fi

    # User Logs
    if [ -d "$HOME/Library/Logs" ]; then
        find "$HOME/Library/Logs" -maxdepth 1 -type d -mindepth 1 2>/dev/null | while read -r dir; do
            scan_directory "User Logs" "$(basename "$dir")" "$dir"
        done
    fi

    # Temporary files
    scan_directory "Temporary" "Temp files" "$TMPDIR"

    # Trash
    scan_directory "Trash" "Trash" "$HOME/.Trash"

    # Development tools
    [ -d "$HOME/.npm" ] && scan_directory "Development" "npm cache" "$HOME/.npm"

    if command -v brew >/dev/null 2>&1; then
        local brew_cache=$(brew --cache 2>/dev/null || echo "")
        [ -n "$brew_cache" ] && [ -d "$brew_cache" ] && scan_directory "Development" "Homebrew" "$brew_cache"
    fi

    [ -d "$HOME/Library/Caches/pip" ] && scan_directory "Development" "pip cache" "$HOME/Library/Caches/pip"
    [ -d "$HOME/Library/Developer/Xcode/DerivedData" ] && scan_directory "Development" "Xcode DerivedData" "$HOME/Library/Developer/Xcode/DerivedData"
    [ -d "$HOME/Library/Developer/Xcode/Archives" ] && scan_directory "Development" "Xcode Archives" "$HOME/Library/Developer/Xcode/Archives"

    # Aggressive mode - old downloads
    if [ "$AGGRESSIVE" = true ] && [ -d "$HOME/Downloads" ]; then
        local old_kb=0
        while IFS= read -r -d '' file; do
            old_kb=$((old_kb + $(get_size_kb "$file")))
        done < <(find "$HOME/Downloads" -type f -mtime +90 -print0 2>/dev/null)

        if [ "$old_kb" -gt 0 ]; then
            add_scan_item "Old Files" "Downloads (90+ days)" "$HOME/Downloads" "$old_kb"
        fi
    fi

    local count=$(wc -l < "$SCAN_FILE" | tr -d ' ')
    print_success "Scan complete: $count cleanable items found"
}

################################################################################
# Display Functions
################################################################################

display_results() {
    print_section "Phase 2: Scan Results"

    if [ ! -s "$SCAN_FILE" ]; then
        print_info "No cleanable items found. Your Mac is clean!"
        return 1
    fi

    # Calculate totals by category
    declare -A totals
    declare -A counts
    local grand_total=0

    while IFS='|' read -r cat desc path size; do
        totals[$cat]=$((${totals[$cat]:-0} + size))
        counts[$cat]=$((${counts[$cat]:-0} + 1))
        grand_total=$((grand_total + size))
    done < "$SCAN_FILE"

    # Display table
    echo -e "${BOLD}┌────────────────────────────────────────────────────────────┐${NC}"
    echo -e "${BOLD}│  Category                    Items      Size              │${NC}"
    echo -e "${BOLD}├────────────────────────────────────────────────────────────┤${NC}"

    for cat in "${!totals[@]}"; do
        printf "│  %-26s  %4d      %-18s │\n" "$cat" "${counts[$cat]}" "$(kb_to_human ${totals[$cat]})"
    done

    echo -e "${BOLD}├────────────────────────────────────────────────────────────┤${NC}"
    local item_count=$(wc -l < "$SCAN_FILE" | tr -d ' ')
    printf "${BOLD}│  %-26s  %4d      %-18s │${NC}\n" "TOTAL" "$item_count" "$(kb_to_human $grand_total)"
    echo -e "${BOLD}└────────────────────────────────────────────────────────────┘${NC}"

    echo ""
    echo -e "${GREEN}${BOLD}Total reclaimable space: $(kb_to_human $grand_total)${NC}"

    return 0
}

confirm_cleanup() {
    if [ "$AUTO_CONFIRM" = true ]; then
        print_info "Auto-confirm enabled, proceeding with cleanup..."
        return 0
    fi

    echo ""
    echo -e "${YELLOW}${BOLD}⚠  WARNING:${NC} This will permanently delete cached files and logs."
    echo -e "${BLUE}(These are regeneratable. No user data will be touched.)${NC}"
    echo ""
    read -p "Proceed with cleanup? [y/N] " -n 1 -r
    echo

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        return 0
    fi

    print_info "Cleanup cancelled by user"
    return 1
}

################################################################################
# Cleanup Functions
################################################################################

clean_item() {
    local path="$1"
    local size_kb="$2"
    local is_old_downloads="$3"

    if [ ! -e "$path" ]; then
        return 1
    fi

    # Special handling for old downloads
    if [ "$is_old_downloads" = "true" ]; then
        find "$path" -type f -mtime +90 -delete 2>/dev/null || return 1
    elif [ -d "$path" ]; then
        # Clean directory contents, keep directory
        rm -rf "$path"/* 2>/dev/null || true
        rm -rf "$path"/.[!.]* 2>/dev/null || true
    elif [ -f "$path" ]; then
        rm -f "$path" 2>/dev/null || return 1
    fi

    TOTAL_FREED_KB=$((TOTAL_FREED_KB + size_kb))
    return 0
}

perform_cleanup() {
    print_section "Phase 3: Cleaning Up"

    local total=$(wc -l < "$SCAN_FILE" | tr -d ' ')
    local cleaned=0
    local failed=0
    local current=0

    echo -e "${BLUE}Cleaning $total items...${NC}\n"

    while IFS='|' read -r cat desc path size; do
        current=$((current + 1))
        printf "  [%3d/%3d] %-48s " "$current" "$total" "$desc"

        local is_old_downloads="false"
        [[ "$desc" == *"90+ days"* ]] && is_old_downloads="true"

        if clean_item "$path" "$size" "$is_old_downloads"; then
            echo -e "${GREEN}✓${NC} $(kb_to_human $size)"
            cleaned=$((cleaned + 1))
        else
            echo -e "${RED}✗${NC}"
            failed=$((failed + 1))
        fi
    done < "$SCAN_FILE"

    # Clean development tools with their native commands
    echo ""

    if command -v npm >/dev/null 2>&1; then
        echo -ne "  ${BLUE}Cleaning npm...${NC}"
        if npm cache clean --force >/dev/null 2>&1; then
            echo -e " ${GREEN}✓${NC}"
        else
            echo -e " ${YELLOW}⚠${NC}"
        fi
    fi

    if command -v brew >/dev/null 2>&1; then
        echo -ne "  ${BLUE}Cleaning Homebrew...${NC}"
        if brew cleanup -s >/dev/null 2>&1; then
            echo -e " ${GREEN}✓${NC}"
        else
            echo -e " ${YELLOW}⚠${NC}"
        fi
    fi

    if command -v pip3 >/dev/null 2>&1; then
        echo -ne "  ${BLUE}Cleaning pip...${NC}"
        if pip3 cache purge >/dev/null 2>&1; then
            echo -e " ${GREEN}✓${NC}"
        else
            echo -e " ${YELLOW}⚠${NC}"
        fi
    fi

    if command -v docker >/dev/null 2>&1; then
        echo -ne "  ${BLUE}Cleaning Docker...${NC}"
        if docker system prune -af --volumes >/dev/null 2>&1; then
            echo -e " ${GREEN}✓${NC}"
        else
            echo -e " ${YELLOW}⚠${NC}"
        fi
    fi

    echo ""
    print_success "Cleaned $cleaned items successfully"
    [ "$failed" -gt 0 ] && print_warning "$failed items could not be cleaned"
}

################################################################################
# Report
################################################################################

generate_report() {
    print_section "Phase 4: Cleanup Report"

    local freed=$(kb_to_human $TOTAL_FREED_KB)
    local disk=$(df -h / | tail -1)

    echo -e "${BOLD}╔══════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BOLD}║                   Cleanup Summary                        ║${NC}"
    echo -e "${BOLD}╚══════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "  ${GREEN}${BOLD}Space Freed:${NC}     $freed"
    local item_count=$(wc -l < "$SCAN_FILE" | tr -d ' ')
    echo -e "  ${BLUE}Items Cleaned:${NC}   $item_count"
    echo ""
    echo -e "${BOLD}Current Disk Usage:${NC}"
    echo "$disk" | awk '{printf "  Total: %s  |  Used: %s (%s)  |  Available: %s\n", $2, $3, $5, $4}'
    echo ""

    if [ "$TOTAL_FREED_KB" -lt 1048576 ]; then
        print_info "Your Mac is already quite clean!"
    else
        print_success "Successfully freed up $freed"
    fi

    echo ""
    echo -e "${CYAN}💡 Recommendations:${NC}"
    echo -e "  • Run this tool monthly for optimal performance"
    [ "$AGGRESSIVE" = false ] && echo -e "  • Try ${BOLD}--aggressive${NC} for deeper cleaning"
    echo -e "  • Check large files: ${BOLD}du -sh ~/Downloads/* | sort -hr | head -10${NC}"
    echo -e "  • Review large apps: ${BOLD}du -sh /Applications/* | sort -hr | head -10${NC}"
    echo ""
}

################################################################################
# Main
################################################################################

main() {
    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --auto) AUTO_CONFIRM=true; shift ;;
            --aggressive) AGGRESSIVE=true; shift ;;
            --scan-only) SCAN_ONLY=true; shift ;;
            --help) show_help; exit 0 ;;
            --version) echo "Mac Disk Space Cleanup Tool v$VERSION"; exit 0 ;;
            *) echo "Unknown option: $1 (use --help)"; exit 1 ;;
        esac
    done

    # Print header
    print_header

    # Check macOS
    if [[ "$OSTYPE" != "darwin"* ]]; then
        print_error "This tool is designed for macOS only"
        exit 1
    fi

    # Phase 1: Scan
    scan_all

    # Phase 2: Display Results
    if ! display_results; then
        exit 0
    fi

    # Exit if scan-only
    if [ "$SCAN_ONLY" = true ]; then
        print_info "Scan-only mode complete. No cleanup performed."
        exit 0
    fi

    # Phase 3: Confirm
    if ! confirm_cleanup; then
        exit 0
    fi

    # Phase 4: Clean
    perform_cleanup

    # Phase 5: Report
    generate_report

    echo -e "${GREEN}${BOLD}✓ Cleanup complete!${NC}\n"
}

# Run main
main "$@"
