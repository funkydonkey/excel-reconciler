#!/bin/bash
# Creates shareable skill package for Claude Code users

SKILL_NAME="excel-reconciler"
VERSION="1.0.0"
OUTPUT_FILE="${SKILL_NAME}-skill-v${VERSION}.tar.gz"

echo "========================================"
echo "Creating Claude Code Skill Package"
echo "========================================"
echo ""

# Remove old package if exists
if [ -f "$OUTPUT_FILE" ]; then
    echo "Removing old package..."
    rm "$OUTPUT_FILE"
fi

# Create temporary directory
TEMP_DIR=$(mktemp -d)
PACKAGE_DIR="$TEMP_DIR/$SKILL_NAME"
mkdir -p "$PACKAGE_DIR"

echo "Copying skill files..."

# Copy skill essentials
cp SKILL.md "$PACKAGE_DIR/"
cp -r scripts "$PACKAGE_DIR/"
cp requirements.txt "$PACKAGE_DIR/"
cp README.md "$PACKAGE_DIR/"
cp LICENSE "$PACKAGE_DIR/"
cp SKILL_INSTALL.md "$PACKAGE_DIR/"
cp install-skill.sh "$PACKAGE_DIR/"

# Make install script executable
chmod +x "$PACKAGE_DIR/install-skill.sh"

echo "Creating tarball..."

# Create tarball
cd "$TEMP_DIR"
tar -czf "$OLDPWD/$OUTPUT_FILE" "$SKILL_NAME"

# Clean up
cd "$OLDPWD"
rm -rf "$TEMP_DIR"

echo ""
echo "========================================"
echo "Package created: $OUTPUT_FILE"
echo "========================================"
echo ""
echo "Contents:"
tar -tzf "$OUTPUT_FILE" | head -20
echo ""
echo "Users can install with:"
echo "  tar -xzf $OUTPUT_FILE"
echo "  cd $SKILL_NAME"
echo "  ./install-skill.sh"
echo ""
echo "Or manually:"
echo "  cp -r $SKILL_NAME ~/.claude/skills/"
echo "  cd ~/.claude/skills/$SKILL_NAME"
echo "  pip install -r requirements.txt"
echo ""
