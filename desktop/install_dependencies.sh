#!/bin/bash
# Excel Reconciler - Dependency Installation (Mac/Linux)
# This script installs required Python packages

echo "========================================"
echo "Excel Reconciler - Installing Dependencies"
echo "========================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed"
    echo "Please install Python 3 from https://www.python.org/downloads/"
    exit 1
fi

echo "Python found. Installing dependencies..."
echo ""

# Install requirements
python3 -m pip install --upgrade pip
python3 -m pip install pandas>=2.0.0 openpyxl>=3.1.0 tqdm>=4.65.0

if [ $? -ne 0 ]; then
    echo ""
    echo "ERROR: Failed to install dependencies"
    exit 1
fi

echo ""
echo "========================================"
echo "Installation Complete!"
echo "========================================"
echo ""
echo "You can now use run_reconciler.sh to compare Excel files"
echo ""
