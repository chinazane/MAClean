#!/bin/bash

echo "╔══════════════════════════════════════════════════════════╗"
echo "║   Mac Disk Space Cleanup Tool - Installer               ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ Error: This tool is for macOS only"
    exit 1
fi

# Get installation directory
INSTALL_DIR="/usr/local/bin"

echo "Installation Directory: $INSTALL_DIR"
echo ""
read -p "Install mac-cleanup to $INSTALL_DIR? [Y/n] " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Nn]$ ]]; then
    echo "Installing..."
    
    # Copy binaries
    sudo cp bin/mac-cleanup "$INSTALL_DIR/mac-cleanup" || exit 1
    sudo cp bin/verify-cleanup "$INSTALL_DIR/verify-cleanup" || exit 1
    
    # Set permissions
    sudo chmod +x "$INSTALL_DIR/mac-cleanup"
    sudo chmod +x "$INSTALL_DIR/verify-cleanup"
    
    echo ""
    echo "✅ Installation complete!"
    echo ""
    echo "Usage:"
    echo "  mac-cleanup --help       # Show help"
    echo "  mac-cleanup --dry-run    # Preview cleanup"
    echo "  mac-cleanup              # Run cleanup"
    echo "  verify-cleanup           # Verify results"
    echo ""
    echo "Documentation: docs/README.md"
else
    echo "Installation cancelled"
fi
