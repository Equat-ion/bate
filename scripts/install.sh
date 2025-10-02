#!/bin/bash
# Installation script for Bate Text Editor

set -e

echo "Installing Bate Text Editor..."

# Build the application first
echo "Building application..."
source .venv/bin/activate 2>/dev/null || python -m venv .venv && source .venv/bin/activate
pip install pyinstaller
pyinstaller packaging/text-editor.spec

# Install binary
echo "Installing binary to /usr/local/bin/..."
sudo cp dist/bate /usr/local/bin/bate
sudo chmod +x /usr/local/bin/bate

# Install desktop file
echo "Installing desktop entry..."
sudo cp packaging/bate.desktop /usr/share/applications/
sudo chmod 644 /usr/share/applications/bate.desktop

# Install icon
echo "Installing icon..."
sudo mkdir -p /usr/share/icons/hicolor/128x128/apps/
sudo cp assets/bate-logo.png /usr/share/icons/hicolor/128x128/apps/bate.png
sudo chmod 644 /usr/share/icons/hicolor/128x128/apps/bate.png

# Create icon symlinks for different sizes
sudo mkdir -p /usr/share/icons/hicolor/48x48/apps/
sudo mkdir -p /usr/share/icons/hicolor/64x64/apps/
sudo ln -sf ../128x128/apps/bate.png /usr/share/icons/hicolor/48x48/apps/bate.png
sudo ln -sf ../128x128/apps/bate.png /usr/share/icons/hicolor/64x64/apps/bate.png

# Update icon cache
sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor/ 2>/dev/null || true

# Update desktop database
sudo update-desktop-database /usr/share/applications/ 2>/dev/null || true

echo "Installation complete!"
echo "You can now run 'bate' from the terminal or find it in your applications menu."