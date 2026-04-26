# Excel Reconciler

![Python Version](https://img.shields.io/badge/python-3.8+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

A powerful cell-by-cell comparison tool for Excel files that generates detailed, formatted reconciliation reports.

## Features

- ✅ **Cell-by-cell comparison** with precise difference tracking
- 📊 **Formatted Excel reports** with color-coded differences
- 📈 **Summary statistics** including match rates and total differences
- 🔢 **Smart numeric comparison** with configurable floating-point tolerance
- 📝 **Detailed difference descriptions** explaining what doesn't match
- 🎨 **Professional formatting** with auto-sized columns and headers
- 📉 **Progress tracking** for large file comparisons
- 🔍 **Handles different file sizes** gracefully

## Installation

Choose the installation method that works best for you:

### Option 1: Desktop Users (Easiest)

**Download the desktop package** - no command line needed!

1. Download the `excel-reconciler-desktop.zip` file
2. Extract the ZIP file to a folder
3. Follow instructions in `desktop/README_DESKTOP.md`
4. Double-click `install_dependencies.bat` (Windows) or `install_dependencies.sh` (Mac/Linux)
5. Use `run_reconciler.bat` or `run_reconciler.sh` to compare files

Perfect for: Non-technical users, business analysts, accountants

### Option 2: CLI Users (Developers)

**Install via command line:**

```bash
# Clone or download this repository
git clone https://github.com/yourusername/excel-reconciler.git
cd excel-reconciler

# Install dependencies
pip install -r requirements.txt
```

Perfect for: Developers, data engineers, automation workflows

## Usage

### Desktop Users

Double-click the run script and follow the prompts. See `desktop/README_DESKTOP.md` for detailed instructions.

### CLI Users - Basic Usage

```bash
python scripts/reconcile_excel.py \
  --file1 source.xlsx \
  --file2 target.xlsx \
  --output_file report.xlsx \
  --sheet_name Sheet1
```

### Advanced Usage

```bash
python scripts/reconcile_excel.py \
  --file1 production_data.xlsx \
  --file2 staging_data.xlsx \
  --output_file differences.xlsx \
  --sheet_name "Q1 Results" \
  --name_file1 "Production" \
  --name_file2 "Staging" \
  --tolerance 0.001
```

## Output Report

The generated Excel report includes:

### 1. Summary Sheet
- File names and sheet being compared
- Total cells compared
- Number of discrepancies found
- Match rate percentage
- Tolerance used

### 2. Differences Sheet
- **Cell Address**: Exact location of difference (e.g., "B5", "AA123")
- **Value in File 1**: The value from first file
- **Value in File 2**: The value from second file
- **Difference Type**: Detailed explanation:
  - "Numeric difference: 0.000150 (0.15%)" for numbers
  - "Missing in File1, present in File2" for missing cells
  - "Text differs (length: 10 vs 12)" for text
  - "Type mismatch: float vs str" for type differences

All difference rows are highlighted in light red for easy scanning.

## Command-Line Arguments

| Argument | Required | Description | Default |
|----------|----------|-------------|---------|
| `--file1` | Yes | Path to first Excel file | - |
| `--file2` | Yes | Path to second Excel file | - |
| `--output_file` | Yes | Path for output report | - |
| `--sheet_name` | Yes | Sheet name to compare | - |
| `--name_file1` | No | Display name for first file | "File 1" |
| `--name_file2` | No | Display name for second file | "File 2" |
| `--tolerance` | No | Float comparison tolerance | 1e-9 |

## Use Cases

- **Data validation** - Verify data migrations or transformations
- **QA testing** - Compare expected vs actual outputs
- **Audit compliance** - Document data reconciliation for audits
- **Version comparison** - Track changes between file versions
- **ETL validation** - Verify extract-transform-load processes

## Requirements

- Python 3.8 or higher
- pandas >= 2.0.0
- openpyxl >= 3.1.0
- tqdm >= 4.65.0

## Limitations

- Files must have the same sheet name in both files
- Maximum 16,384 columns (Excel XLS limit)
- Compares cell values only (not formulas or formatting)
- Both files must be .xlsx or .xls format
- Large files (>100MB) may require significant memory

## Troubleshooting

### "Sheet not found" error

List available sheets first:
```bash
python -c "import pandas as pd; print(pd.ExcelFile('yourfile.xlsx').sheet_names)"
```

### Memory errors on large files

- Close other applications
- Process sheets individually if file has multiple sheets
- Consider increasing system swap/virtual memory

### Tolerance too strict

Increase tolerance for numeric comparisons:
```bash
--tolerance 0.01  # For percentages
--tolerance 0.001 # For currency with 3 decimal places
```

## Documentation

For detailed usage as a Claude Code skill, see [SKILL.md](SKILL.md).

## Contributing

Contributions welcome! Please feel free to submit issues or pull requests.

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Changelog

### v1.0.0 (2026-04-26)
- Initial release
- Cell-by-cell comparison with detailed reporting
- Formatted Excel output with summary statistics
- Configurable floating-point tolerance
- Progress tracking for large files
