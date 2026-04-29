#!/bin/bash

echo "╔══════════════════════════════════════════════════════════╗"
echo "║   Mac Cleanup - Global Installation                     ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "This will install 'maclean' to /usr/local/bin"
echo "so you can run it from anywhere without parameters."
echo ""
echo "You will be prompted for your password."
echo ""
read -p "Continue? [Y/n] " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Nn]$ ]]; then
    echo ""
    echo "Installing..."

    # Copy script as 'maclean' (no .sh extension)
    sudo cp maclean /usr/local/bin/maclean
    sudo chmod +x /usr/local/bin/maclean

    # Also install verification tool
    sudo cp verify-cleanup.sh /usr/local/bin/verify-cleanup
    sudo chmod +x /usr/local/bin/verify-cleanup

    echo ""
    echo "✅ Installation complete!"
    echo ""
    echo "🎯 You can now run from anywhere:"
    echo ""
    echo "  maclean              # Run cleanup"
    echo "  maclean --report-only # Preview cleanup"
    echo "  maclean --aggressive # Deep clean"
    echo "  maclean --schedule   # Setup scheduler"
    echo "  maclean --help       # Show help"
    echo ""
    echo "  verify-cleanup       # Verify cleanup results"
    echo ""

    # Test
    if command -v maclean >/dev/null 2>&1; then
        echo "✅ Command verified: maclean is ready!"
    else
        echo "⚠️  Command may need shell reload. Try: source ~/.zshrc"
    fi
else
    echo "Installation cancelled"
fi
