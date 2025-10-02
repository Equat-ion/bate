#!/bin/bash
# Package creation script for Bate Text Editor

set -e

echo "Creating Bate package..."

# Create package directory structure
PKG_DIR="bate-package"
rm -rf "$PKG_DIR"
mkdir -p "$PKG_DIR"/{usr/bin,usr/share/applications,usr/share/icons/hicolor/{48x48,64x64,128x128}/apps}

# Copy binary
cp dist/bate "$PKG_DIR/usr/bin/"
chmod +x "$PKG_DIR/usr/bin/bate"

# Copy desktop file
cp packaging/bate.desktop "$PKG_DIR/usr/share/applications/"

# Copy icon to different sizes
cp assets/bate-logo.png "$PKG_DIR/usr/share/icons/hicolor/128x128/apps/bate.png"
ln -sf ../128x128/apps/bate.png "$PKG_DIR/usr/share/icons/hicolor/64x64/apps/bate.png"
ln -sf ../128x128/apps/bate.png "$PKG_DIR/usr/share/icons/hicolor/48x48/apps/bate.png"

# Create package
echo "Creating tarball..."
tar -czf bate-binary-package.tar.gz -C "$PKG_DIR" .

echo "Package created: bate-binary-package.tar.gz"
echo ""
echo "To install manually:"
echo "  sudo tar -xzf bate-binary-package.tar.gz -C /"
echo "  sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor/"
echo "  sudo update-desktop-database /usr/share/applications/"
echo ""
echo "To uninstall:"
echo "  sudo rm /usr/bin/bate"
echo "  sudo rm /usr/share/applications/bate.desktop"
echo "  sudo rm /usr/share/icons/hicolor/*/apps/bate.png"

# Cleanup
rm -rf "$PKG_DIR"