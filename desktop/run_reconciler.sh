#!/bin/bash
# Excel Reconciler - Easy Run Script (Mac/Linux)
# Run this file to compare Excel files

echo "========================================"
echo "Excel Reconciler"
echo "========================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed"
    echo "Please run install_dependencies.sh first"
    exit 1
fi

echo "This tool compares two Excel files cell by cell."
echo ""

# Get input files
read -p "Enter path to first Excel file: " FILE1
read -p "Enter path to second Excel file: " FILE2
read -p "Enter path for output report (e.g., report.xlsx): " OUTPUT
read -p "Enter sheet name to compare: " SHEET

echo ""
echo "Optional settings (press Enter to use defaults):"
read -p "Display name for first file [File 1]: " NAME1
read -p "Display name for second file [File 2]: " NAME2
read -p "Tolerance for numeric comparison [0.000000001]: " TOL

# Set defaults if empty
NAME1=${NAME1:-"File 1"}
NAME2=${NAME2:-"File 2"}
TOL=${TOL:-1e-9}

echo ""
echo "========================================"
echo "Running reconciliation..."
echo "========================================"
echo ""

# Run the reconciler
python3 reconcile_excel.py \
  --file1 "$FILE1" \
  --file2 "$FILE2" \
  --output_file "$OUTPUT" \
  --sheet_name "$SHEET" \
  --name_file1 "$NAME1" \
  --name_file2 "$NAME2" \
  --tolerance "$TOL"

echo ""
echo "========================================"
echo "Done!"
echo "========================================"
echo ""
