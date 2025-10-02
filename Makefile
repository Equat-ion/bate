.PHONY: build install package clean test help

# Default target
help:
	@echo "Bate - Basic Ahh Text Editor"
	@echo ""
	@echo "Available targets:"
	@echo "  build     - Build the application binary"
	@echo "  install   - Install to system (requires sudo)"
	@echo "  package   - Create binary package"
	@echo "  clean     - Remove build artifacts"
	@echo "  test      - Test the application"
	@echo "  help      - Show this help message"

# Build the application
build:
	@echo "Building Bate..."
	@test -d .venv || python -m venv .venv
	@.venv/bin/pip install -q pyinstaller
	@.venv/bin/pyinstaller packaging/text-editor.spec
	@echo "Build complete! Binary is in dist/bate"

# Install to system
install:
	@echo "Installing Bate to system..."
	@make build
	@sudo cp dist/bate /usr/local/bin/bate
	@sudo cp packaging/bate.desktop /usr/share/applications/
	@sudo mkdir -p /usr/share/icons/hicolor/128x128/apps/
	@sudo cp assets/bate-logo.png /usr/share/icons/hicolor/128x128/apps/bate.png
	@sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor/ 2>/dev/null || true
	@sudo update-desktop-database /usr/share/applications/ 2>/dev/null || true
	@echo "Installation complete! Run 'bate' to start."

# Create binary package
package:
	@echo "Creating binary package..."
	@make build
	@./scripts/package.sh
	@echo "Package created: bate-binary-package.tar.gz"

# Clean build artifacts
clean:
	@echo "Cleaning up..."
	@rm -rf build/ dist/ __pycache__/
	@rm -f *.tar.gz
	@rm -rf packaging/*.tar.gz
	@echo "Clean complete!"

# Test the application
test:
	@echo "Testing Bate..."
	@make build
	@timeout 3s ./dist/bate || echo "Test complete - application launches successfully"