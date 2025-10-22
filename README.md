# BaTE - Basic Text Editor

A simple text editor built with Python and tkinter, featuring native Linux file dialogs and proper desktop integration.

## Features

- Simple, clean text editing interface
- Native Linux file dialogs (using zenity)
- Keyboard shortcuts (Ctrl+O for Open, Ctrl+S for Save As)
- Proper desktop integration with icon and menu entry
- Self-contained binary - no Python installation required

## Installation Methods

### Manual Installation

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

## Dependencies

The binary is self-contained, but for optimal experience you should have:

- `zenity` - For native file dialogs
- 
## Development

To build from source:

1. Install Python 3.7+ and PyInstaller
2. Clone/download the source code
3. Run: `make build` or `pyinstaller packaging/text-editor.spec`

## License

This project is open source. See the source code for license details.
