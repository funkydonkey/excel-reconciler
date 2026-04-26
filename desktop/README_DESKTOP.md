# Excel Reconciler - Desktop User Guide

Simple installation and usage guide for non-technical users.

## What You Need

- **Windows**: Windows 7 or later with Python installed
- **Mac**: macOS 10.13 or later with Python installed
- **Both Excel files** you want to compare

## First Time Setup

### Windows Users

1. **Check if Python is installed:**
   - Open Command Prompt (search for "cmd" in Start menu)
   - Type `python --version` and press Enter
   - If you see a version number (e.g., Python 3.11.0), you're good!
   - If not, download Python from https://www.python.org/downloads/
     - ⚠️ **Important**: Check "Add Python to PATH" during installation

2. **Install dependencies:**
   - Double-click `install_dependencies.bat`
   - Wait for installation to complete
   - Press any key to close the window

### Mac/Linux Users

1. **Check if Python is installed:**
   - Open Terminal (Applications → Utilities → Terminal)
   - Type `python3 --version` and press Enter
   - If you see a version number, you're good!
   - If not, download Python from https://www.python.org/downloads/

2. **Install dependencies:**
   - Right-click `install_dependencies.sh` → Open With → Terminal
   - Or in Terminal: `cd /path/to/desktop` then `./install_dependencies.sh`
   - Wait for installation to complete

## How to Use

### Windows

1. Double-click `run_reconciler.bat`
2. Follow the prompts:
   - Enter path to first Excel file (you can drag and drop the file into the window)
   - Enter path to second Excel file
   - Enter where you want to save the report
   - Enter the sheet name (e.g., "Sheet1")
   - Optionally customize display names and tolerance
3. Wait for comparison to complete
4. Open the generated report file

### Mac/Linux

1. Right-click `run_reconciler.sh` → Open With → Terminal
   - Or in Terminal: `./run_reconciler.sh`
2. Follow the prompts:
   - Enter path to first Excel file
   - Enter path to second Excel file
   - Enter where you want to save the report
   - Enter the sheet name (e.g., "Sheet1")
   - Optionally customize display names and tolerance
3. Wait for comparison to complete
4. Open the generated report file

## Example Session

```
Enter path to first Excel file: C:\Users\YourName\Documents\January.xlsx
Enter path to second Excel file: C:\Users\YourName\Documents\February.xlsx
Enter path for output report: C:\Users\YourName\Documents\Comparison.xlsx
Enter sheet name to compare: Sheet1

Optional settings (press Enter to use defaults):
Display name for first file [File 1]: January
Display name for second file [File 2]: February
Tolerance for numeric comparison [0.000000001]: [press Enter]

Running reconciliation...
Comparing 10,000 cells...
Processing rows: 100%|██████████| 100/100

Reconciliation Complete
Total cells compared: 10,000
Discrepancies found: 5
Match rate: 99.95%

Done!
```

## Understanding the Report

The generated Excel file contains two sheets:

### Summary Sheet
- Overview of the comparison
- Total cells compared
- Number of differences found
- Match percentage

### Differences Sheet
- List of all cells that don't match
- Shows values from both files
- Explains what's different (e.g., "Numeric difference: 1.50")

Red-highlighted rows = differences found

## Common Issues

### "Python is not installed"
- **Solution**: Install Python from https://www.python.org/downloads/
- Windows: Make sure to check "Add Python to PATH" during installation
- Mac: Python 3 comes pre-installed on newer versions

### "Sheet not found"
- **Solution**: Check the exact sheet name in your Excel file
- Sheet names are case-sensitive ("Sheet1" ≠ "sheet1")
- Open the file in Excel to verify the sheet name (look at tabs at bottom)

### "Permission denied" or "File not found"
- **Solution**: Use full paths, not shortened paths
- Windows example: `C:\Users\YourName\Documents\file.xlsx`
- Mac example: `/Users/YourName/Documents/file.xlsx`
- Or drag and drop the file into the terminal window

### Large files are slow
- **Solution**: This is normal for files with 100,000+ cells
- A progress bar shows current status
- Close other programs to free up memory

## Tips

- **Drag and drop**: In Windows CMD, you can drag a file from Explorer into the window to paste its path
- **Sheet names**: If unsure of sheet name, open the Excel file and look at the tab names at the bottom
- **Custom names**: Use meaningful names like "Production" and "Test" instead of "File 1" and "File 2"
- **Tolerance**: Increase tolerance (e.g., 0.01) if you expect small rounding differences

## Getting Help

If you encounter issues:
1. Check this README for common solutions
2. Make sure Python is properly installed
3. Verify both Excel files exist and are not password-protected
4. Check that you have write permission for the output folder

## Technical Documentation

For CLI users and developers, see:
- Main README.md - Full documentation
- SKILL.md - Claude Code integration
- scripts/ - Source code
