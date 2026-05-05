# Excel Reconciler

A Claude skill for cell-by-cell comparison of Excel files that generates detailed, formatted reconciliation reports.

## Features

- Cell-by-cell comparison with precise difference tracking
- Formatted Excel reports with color-coded differences
- Summary statistics including match rates and total differences
- Smart numeric comparison with configurable floating-point tolerance
- Detailed difference descriptions explaining what doesn't match
- Handles different file sizes gracefully

## Installation

### Option 1: Claude Desktop

1. Download `excel-reconciler-desktop-1.0.0.zip` from [Here]([https://github.com/funkydonkey/excel-reconciler/releases](https://github.com/funkydonkey/excel-reconciler/blob/e6ae8b0fcc5a5ef7c532c289a78a6bb3a5462346/excel-reconciler-desktop-1.0.0.zip))
2. Open Claude Desktop → Skills → Upload Skill → select the ZIP
3. Install Python dependencies: `pip install pandas openpyxl tqdm`

### Option 2: Claude Code

```bash
git clone https://github.com/funkydonkey/excel-reconciler.git ~/.claude/skills/excel-reconciler
pip install pandas openpyxl tqdm
```

Restart Claude Code — the skill is available immediately.

## Usage

Just ask Claude to compare files:

```
Compare /path/to/file1.xlsx and /path/to/file2.xlsx
```

Claude will run the reconciliation and explain the results.

## Output Report

The generated Excel report includes two sheets:

### Summary Sheet
- File names and sheet being compared
- Total cells compared
- Number of discrepancies found
- Match rate percentage
- Tolerance used

### Differences Sheet
- **Cell Address**: Exact location of difference (e.g., "B5", "AA123")
- **Value in File 1**: The value from the first file
- **Value in File 2**: The value from the second file
- **Difference Type**: Human-readable explanation:
  - `Numeric difference: 0.000150 (0.15%)` for numbers
  - `Missing in File1, present in File2` for missing cells
  - `Text differs (length: 10 vs 12)` for text
  - `Type mismatch: float vs str` for type differences

All difference rows are highlighted in light red for easy scanning.

## Limitations

- Files must have the same sheet name in both files
- Maximum 16,384 columns (Excel format limit)
- Compares cell values only, not formulas or formatting
- Both files must be `.xlsx` or `.xls` format
- Large files (>100MB) may require significant memory

## License

MIT License — see [LICENSE](LICENSE) for details.
