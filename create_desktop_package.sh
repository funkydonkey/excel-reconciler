#!/bin/bash
# Creates Claude Desktop skill package (for app skill upload)

PACKAGE_NAME="excel-reconciler"
VERSION="1.0.0"
OUTPUT_FILE="${PACKAGE_NAME}-desktop-${VERSION}.zip"

echo "========================================"
echo "Creating Claude Desktop Skill Package"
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
mkdir -p "$PACKAGE_DIR/scripts"

echo "Copying skill files..."

# Copy skill essentials for Claude Desktop
cp SKILL.md "$PACKAGE_DIR/"
cp scripts/reconcile_excel.py "$PACKAGE_DIR/scripts/"
cp requirements.txt "$PACKAGE_DIR/"
cp LICENSE "$PACKAGE_DIR/"

# Create installation README for Claude Desktop
cat > "$PACKAGE_DIR/README.md" <<'EOF'
# Excel Reconciler - Claude Desktop Skill

Cell-by-cell Excel comparison skill for Claude Desktop.

## Installation in Claude Desktop

1. **Download this ZIP** (excel-reconciler-desktop-1.0.0.zip)
2. **Open Claude Desktop** app
3. **Upload skill:**
   - Click Skills menu
   - Select "Upload Skill"
   - Choose this ZIP file
4. **Install dependencies:**
   ```bash
   pip install pandas openpyxl tqdm
   ```

## Usage

Once installed, Claude Desktop can help you:
- Compare Excel files cell-by-cell
- Identify discrepancies and variances
- Generate formatted reconciliation reports

Example:
```
You: Compare /path/to/file1.xlsx and /path/to/file2.xlsx

Claude: [Uses excel-reconciler skill to run comparison and analyze results]
```

## Requirements

- Python 3.8+
- pandas >= 2.0.0
- openpyxl >= 3.1.0
- tqdm >= 4.65.0

## License

MIT License - See LICENSE file
EOF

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
echo "For Claude Desktop app skill upload."
echo "Users upload this ZIP via Skills > Upload Skill menu."
