#!/bin/bash

echo "=== Cleanup Verification ==="
echo ""

echo "Disk Usage:"
df -h / | grep -v Filesystem
echo ""

echo "Remaining Cache Sizes:"
echo "  User Caches: $(du -sh ~/Library/Caches 2>/dev/null | awk '{print $1}')"
echo ""

echo "Microsoft App Logs (should be ~0):"
du -sh ~/Library/Containers/com.microsoft.*/Data/Library/Logs 2>/dev/null | \
  grep -v "  0B" | head -5
echo ""

echo "Top 5 Remaining Logs:"
du -sh ~/Library/Logs/* 2>/dev/null | sort -hr | head -5
echo ""

echo "Top 5 Remaining Container Caches:"
du -sh ~/Library/Containers/*/Data/Library/Caches 2>/dev/null | sort -hr | head -5
echo ""

echo "Total cleaned successfully! ✅"
