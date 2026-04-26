#!/bin/bash
# Creates desktop distribution package for Excel Reconciler

PACKAGE_NAME="excel-reconciler-desktop"
VERSION="1.0.0"
OUTPUT_FILE="${PACKAGE_NAME}-${VERSION}.zip"

echo "========================================"
echo "Creating Desktop Package"
echo "========================================"
echo ""

# Remove old package if exists
if [ -f "$OUTPUT_FILE" ]; then
    echo "Removing old package..."
    rm "$OUTPUT_FILE"
fi

# Create temporary directory
TEMP_DIR=$(mktemp -d)
PACKAGE_DIR="$TEMP_DIR/$PACKAGE_NAME"
mkdir -p "$PACKAGE_DIR"

echo "Copying files..."

# Copy desktop files
cp desktop/reconcile_excel.py "$PACKAGE_DIR/"
cp desktop/install_dependencies.bat "$PACKAGE_DIR/"
cp desktop/install_dependencies.sh "$PACKAGE_DIR/"
cp desktop/run_reconciler.bat "$PACKAGE_DIR/"
cp desktop/run_reconciler.sh "$PACKAGE_DIR/"
cp desktop/README_DESKTOP.md "$PACKAGE_DIR/README.md"

# Copy license
cp LICENSE "$PACKAGE_DIR/"

# Make shell scripts executable
chmod +x "$PACKAGE_DIR"/*.sh

echo "Creating ZIP archive..."

# Create ZIP (cross-platform compatible)
cd "$TEMP_DIR"
zip -r "$OLDPWD/$OUTPUT_FILE" "$PACKAGE_NAME"

# Clean up
cd "$OLDPWD"
rm -rf "$TEMP_DIR"

echo ""
echo "========================================"
echo "Package created: $OUTPUT_FILE"
echo "========================================"
echo ""
echo "Contents:"
unzip -l "$OUTPUT_FILE"
echo ""
echo "Users can download this ZIP file, extract it,"
echo "and follow the README.md instructions inside."
