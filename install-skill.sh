#!/bin/bash
# Excel Reconciler - Claude Code Skill Installer

SKILL_NAME="excel-reconciler"
INSTALL_DIR="$HOME/.claude/skills/$SKILL_NAME"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "========================================"
echo "Excel Reconciler - Skill Installation"
echo "========================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed"
    echo "Please install Python 3.8+ from https://www.python.org/downloads/"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
echo "✓ Python found: $PYTHON_VERSION"
echo ""

# Create skills directory if doesn't exist
echo "Creating skills directory..."
mkdir -p "$HOME/.claude/skills"

# Check if skill already installed
if [ -d "$INSTALL_DIR" ]; then
    echo "⚠️  Skill already installed at: $INSTALL_DIR"
    read -p "Overwrite existing installation? (y/N): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
    echo "Removing old installation..."
    rm -rf "$INSTALL_DIR"
fi

# Copy skill files
echo "Installing skill to: $INSTALL_DIR"
mkdir -p "$INSTALL_DIR"
cp -r "$SCRIPT_DIR/SKILL.md" "$INSTALL_DIR/"
cp -r "$SCRIPT_DIR/scripts" "$INSTALL_DIR/"
cp -r "$SCRIPT_DIR/requirements.txt" "$INSTALL_DIR/"
cp -r "$SCRIPT_DIR/README.md" "$INSTALL_DIR/"
cp -r "$SCRIPT_DIR/LICENSE" "$INSTALL_DIR/"

echo "✓ Skill files copied"
echo ""

# Install Python dependencies
echo "Installing Python dependencies..."
python3 -m pip install --quiet --upgrade pip
python3 -m pip install --quiet -r "$INSTALL_DIR/requirements.txt"

if [ $? -ne 0 ]; then
    echo ""
    echo "ERROR: Failed to install Python dependencies"
    echo "Try manually: pip install -r $INSTALL_DIR/requirements.txt"
    exit 1
fi

echo "✓ Dependencies installed"
echo ""

# Verify installation
echo "Verifying installation..."
if [ -f "$INSTALL_DIR/scripts/reconcile_excel.py" ]; then
    python3 "$INSTALL_DIR/scripts/reconcile_excel.py" --help > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "✓ Verification passed"
    else
        echo "⚠️  Script found but may have issues"
    fi
else
    echo "ERROR: Script not found after installation"
    exit 1
fi

echo ""
echo "========================================"
echo "Installation Complete!"
echo "========================================"
echo ""
echo "Skill installed to: $INSTALL_DIR"
echo ""
echo "Claude Code will now be able to help you reconcile Excel files."
echo "Just ask: 'Compare file1.xlsx and file2.xlsx'"
echo ""
echo "For manual usage:"
echo "  python $INSTALL_DIR/scripts/reconcile_excel.py --help"
echo ""
