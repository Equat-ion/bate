# Bate - Basic Ahh Text Editor

A simple text editor built with Python and tkinter, featuring native Linux file dialogs and proper desktop integration.

## Features

- Simple, clean text editing interface
- Native Linux file dialogs (using zenity)
- Keyboard shortcuts (Ctrl+O for Open, Ctrl+S for Save As)
- Proper desktop integration with icon and menu entry
- Self-contained binary - no Python installation required

## Installation Methods

### Method 1: Binary Package (Recommended)

1. Download and extract the binary package:
   ```bash
   tar -xzf bate-binary-package.tar.gz
   ```

2. Install system-wide:
   ```bash
   sudo tar -xzf bate-binary-package.tar.gz -C /
   sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor/
   sudo update-desktop-database /usr/share/applications/
   ```

### Method 2: Installation Script

Run the automated installation script:
```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

### Method 3: Arch Linux Package (AUR Style)

If you're on Arch Linux, you can use the provided PKGBUILD:

1. Extract the source:
   ```bash
   tar -xzf bate-1.0.0.tar.gz
   cd bate-1.0.0
   ```

2. Build and install:
   ```bash
   makepkg -si
   ```

### Method 4: Manual Installation

1. Copy the binary:
   ```bash
   sudo cp dist/bate /usr/bin/
   sudo chmod +x /usr/bin/bate
   ```

2. Install desktop integration:
   ```bash
   sudo cp bate.desktop /usr/share/applications/
   sudo cp bate-logo.png /usr/share/icons/hicolor/128x128/apps/bate.png
   ```

3. Update system databases:
   ```bash
   sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor/
   sudo update-desktop-database /usr/share/applications/
   ```

## Running

After installation, you can run Bate in several ways:

- From terminal: `bate`
- From application launcher: Search for "Bate" 
- From file manager: Right-click text files and select "Open with Bate" (if configured)

## Dependencies

The binary is self-contained, but for optimal experience you should have:

- `zenity` - For native file dialogs
- A desktop environment that supports .desktop files

## Uninstallation

To remove Bate:

```bash
sudo rm /usr/bin/bate
sudo rm /usr/share/applications/bate.desktop
sudo rm /usr/share/icons/hicolor/*/apps/bate.png
sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor/
sudo update-desktop-database /usr/share/applications/
```

## Development

To build from source:

1. Install Python 3.7+ and PyInstaller
2. Clone/download the source code
3. Run: `make build` or `pyinstaller packaging/text-editor.spec`

### Using Make (Recommended)

```bash
make help      # Show available commands
make build     # Build the application
make install   # Install to system
make package   # Create binary package
make clean     # Clean build artifacts
make test      # Test the application
```

## License

This project is open source. See the source code for license details.