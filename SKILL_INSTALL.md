# Excel Reconciler - Claude Code Skill Installation

This skill enables Claude Code to help you reconcile (compare) Excel files cell-by-cell with detailed variance reporting.

## Quick Install

### Option 1: Manual Installation

1. **Download** the skill package and extract it

2. **Copy to skills directory:**
   ```bash
   # Create skills directory if it doesn't exist
   mkdir -p ~/.claude/skills

   # Copy the skill
   cp -r excel-reconciler ~/.claude/skills/
   ```

3. **Install Python dependencies:**
   ```bash
   cd ~/.claude/skills/excel-reconciler
   pip install -r requirements.txt
   ```

4. **Verify installation:**
   ```bash
   python scripts/reconcile_excel.py --help
   ```

### Option 2: Quick Install Script

```bash
# Extract package
tar -xzf excel-reconciler-skill.tar.gz

# Run installer
cd excel-reconciler
./install-skill.sh
```

## Usage in Claude Code

Once installed, Claude Code can automatically use this skill when you ask to:
- "Compare these two Excel files"
- "Reconcile production and staging data"
- "Find differences between these spreadsheets"
- "Validate data migration from old to new format"

### Example Conversation

```
You: Compare /path/to/file1.xlsx and /path/to/file2.xlsx on Sheet1

Claude: I'll use the excel-reconciler skill to compare these files.
[Runs reconciliation and analyzes results]

The files have 5 discrepancies out of 10,000 cells (99.95% match rate):
1. Cell C3: Numeric difference of 1.50 (0.75%)
2. Cell B4: Text differs - "Alice" vs "Alicia"
...

Report saved to: /path/to/comparison_report.xlsx
```

## What This Skill Does

### For You (The User)
- Compares Excel files cell-by-cell
- Generates professional Excel reports with variance details
- Handles numeric tolerances (configurable)
- Works with files of different sizes
- Provides match statistics and summaries

### For Claude
- Invokes reconciliation script with correct parameters
- Interprets results and summarizes findings
- Suggests next steps based on discrepancies found
- Helps troubleshoot common issues (missing sheets, file paths, etc.)

## Skill Components

```
~/.claude/skills/excel-reconciler/
├── SKILL.md              # Skill definition (loaded by Claude)
├── scripts/
│   └── reconcile_excel.py  # Python reconciliation tool
├── requirements.txt      # Python dependencies
└── README.md            # Full documentation
```

## Requirements

- Python 3.8+
- pandas >= 2.0.0
- openpyxl >= 3.1.0
- tqdm >= 4.65.0

## Troubleshooting

### Skill Not Loading

Check that skill is in correct location:
```bash
ls ~/.claude/skills/excel-reconciler/SKILL.md
```

Should see the SKILL.md file. If not, reinstall.

### Python Dependencies Missing

Reinstall dependencies:
```bash
cd ~/.claude/skills/excel-reconciler
pip install -r requirements.txt
```

### Script Not Found

Verify script exists and is executable:
```bash
ls -la ~/.claude/skills/excel-reconciler/scripts/reconcile_excel.py
python ~/.claude/skills/excel-reconciler/scripts/reconcile_excel.py --help
```

## Updating the Skill

To update to a newer version:

```bash
# Backup current version (optional)
mv ~/.claude/skills/excel-reconciler ~/.claude/skills/excel-reconciler.backup

# Install new version
tar -xzf excel-reconciler-skill-v2.0.0.tar.gz
cp -r excel-reconciler ~/.claude/skills/

# Install updated dependencies
cd ~/.claude/skills/excel-reconciler
pip install -r requirements.txt
```

## Uninstall

```bash
rm -rf ~/.claude/skills/excel-reconciler
```

## Source Code

Full source code and documentation:
https://github.com/funkydonkey/excel-reconciler

## License

MIT License - See LICENSE file in skill directory
