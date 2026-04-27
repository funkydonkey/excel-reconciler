---
name: excel-reconciler
description: Use when user needs to compare two Excel files cell-by-cell to identify discrepancies, validate data migrations, verify transformations, or reconcile financial reports. Handles numeric differences, missing cells, and type mismatches with detailed variance descriptions.
---

# Excel Reconciler Skill

This skill provides functionality to compare two Excel files cell by cell and generate a detailed, formatted report of any discrepancies found. It is designed for scenarios where both Excel files are expected to have the same row and column structure.

## Prerequisites

- **Python 3.8+** installed on your system
- **Dependencies**: pandas, openpyxl, tqdm (installed via requirements.txt)
- Both Excel files must be in .xlsx or .xls format
- Files should have matching sheet names

## Installation

### For Desktop Users (Non-Technical)

1. Download the `excel-reconciler-desktop.zip` package
2. Extract to a folder
3. Run `install_dependencies.bat` (Windows) or `install_dependencies.sh` (Mac/Linux)
4. Use `run_reconciler.bat` or `run_reconciler.sh` to compare files
5. See `desktop/README_DESKTOP.md` for detailed instructions

### For CLI Users (Developers)

```bash
cd /path/to/excel-reconciler
pip install -r requirements.txt
```

Or install dependencies manually:
```bash
pip install pandas>=2.0.0 openpyxl>=3.1.0 tqdm>=4.65.0
```

## Usage

To use this skill, you will run the `reconcile_excel.py` script located in the `scripts/` directory of this skill. The script requires several command-line arguments:

### Script: `reconcile_excel.py`

**Description:** Compares cell values between two specified Excel files on a given sheet. It accounts for minor floating-point differences and reports all discrepancies.

**Use cases variants:**

*  One tab file: if 2 excels contain only one tab each - just run the script.
*  Multi tabs file: if at least 1 file has more then 1 tab - ask user what to reconcile and use it as `--sheet_name <name>` 

**Arguments:**

*   `--file1 <path>` (Required): The absolute path to the first Excel file.
*   `--file2 <path>` (Required): The absolute path to the second Excel file.
*   `--output_file <path>` (Required): The absolute path where the reconciliation report Excel file will be saved.
*   `--sheet_name <name>` (Required): The name of the sheet to reconcile in both Excel files.
*   `--name_file1 <name>` (Optional): A logical name for the first Excel file, used in the report. Defaults to "File 1".
*   `--name_file2 <name>` (Optional): A logical name for the second Excel file, used in the report. Defaults to "File 2".
*   `--tolerance <float>` (Optional): Tolerance for floating-point comparison. Default: 1e-9 (0.000000001).
     - Use 0.01 for percentage comparisons
     - Use 0.001 for currency with 3 decimal places
     - Use 1e-6 for most scientific calculations

**Example Commands:**

Basic usage (Windows paths):
```bash
python scripts/reconcile_excel.py \
  --file1 "C:\\path\\to\\your\\file1.xlsx" \
  --file2 "C:\\path\\to\\your\\file2.xlsx" \
  --output_file "C:\\path\\to\\your\\report.xlsx" \
  --sheet_name "Sheet1"
```

Advanced usage with custom names and tolerance (Mac/Linux paths):
```bash
python scripts/reconcile_excel.py \
  --file1 "/Users/username/data/production.xlsx" \
  --file2 "/Users/username/data/staging.xlsx" \
  --output_file "/Users/username/reports/differences.xlsx" \
  --sheet_name "Q1 Results" \
  --name_file1 "Production" \
  --name_file2 "Staging" \
  --tolerance 0.001
```

## Output Report

The script generates a professional Excel report with two sheets:

### 1. Summary Sheet (automatically created as first sheet)
- File names being compared
- Sheet name reconciled
- Total cells compared
- Number of discrepancies found
- Number of cells matched
- Match rate percentage
- Tolerance used for numeric comparisons

### 2. Differences Sheet
Contains four columns for each discrepancy:

1. **Cell Address**: Excel coordinates (e.g., "B5", "AA123", "ZZ999")
2. **Value in [File1]**: The value from the first file
3. **Value in [File2]**: The value from the second file
4. **Difference Type**: Human-readable explanation of what doesn't match:
   - "Numeric difference: 0.000150 (0.15%)" - for numeric variances
   - "Missing in Production, present in Staging" - for cells present in one file only
   - "Text differs (length: 10 vs 12)" - for text content differences
   - "Type mismatch: float vs str" - for different data types

### Formatting Features
- Header row with blue background and white text
- Difference rows highlighted in light red
- Auto-sized columns for readability
- Professional alignment and spacing

### Console Output
The script also prints:
- Progress bar during processing
- Summary statistics
- First 10 discrepancies with details
- Success/completion message

**Important**: Always review the output file before reporting results to the user to verify the reconciliation ran correctly.

## Limitations

- **Sheet names must match**: Both files must have a sheet with the specified name
- **Excel column limit**: Maximum 16,384 columns (Excel format limitation)
- **Formula comparison**: Only compares cell *values*, not formulas
- **Formatting ignored**: Does not compare cell formatting, colors, or styles
- **Memory usage**: Large files (>100MB) may require significant RAM
- **File format**: Only supports .xlsx and .xls formats

## Troubleshooting

### "Sheet not found" Error

List available sheets in a file first:
```bash
python -c "import pandas as pd; print(pd.ExcelFile('yourfile.xlsx').sheet_names)"
```

Then use the exact sheet name (case-sensitive) with `--sheet_name`.

### Memory Error on Large Files

For files with millions of cells:
1. Close other applications to free up RAM
2. Process one sheet at a time if the workbook has multiple sheets
3. Consider splitting the reconciliation into smaller chunks
4. Increase system virtual memory/swap space

### Too Many False Positives (Numeric Differences)

Increase the tolerance if small floating-point differences are acceptable:
```bash
--tolerance 0.01    # For percentages
--tolerance 0.001   # For currency
--tolerance 1e-6    # For scientific data
```

### File Permission Errors

Ensure:
- You have read access to both input files
- You have write access to the output directory
- Output file is not already open in Excel
- Paths are absolute, not relative

### Progress Bar Not Showing

If using in a non-interactive environment or CI/CD:
- Progress bar requires terminal support (tqdm)
- Consider redirecting output: `python script.py ... > log.txt 2>&1`