# Changelog

All notable changes to Excel Reconciler will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-04-26

### Added
- Initial release of Excel Reconciler
- Cell-by-cell comparison of Excel files
- Detailed difference reporting with explanations
- Professional Excel output formatting:
  - Summary sheet with reconciliation statistics
  - Differences sheet with color-coded rows
  - Auto-sized columns
  - Bold headers with background colors
- Smart numeric comparison with configurable tolerance
- Progress tracking for large file comparisons (tqdm)
- Comprehensive difference descriptions:
  - Numeric differences with absolute and percentage values
  - Missing cell detection with context
  - Text length comparison
  - Type mismatch detection
- Command-line interface with helpful arguments
- Support for custom file names in reports
- Automatic column width adjustment
- Match rate calculation and display
- Sample discrepancies in console output

### Features
- Handles files with different dimensions
- Floating-point tolerance (default: 1e-9, configurable)
- Both None values are considered equal
- Detailed console output with statistics
- Professional report formatting

### Documentation
- Comprehensive README.md with badges
- Detailed SKILL.md for Claude Code integration
- MIT License
- Examples directory with usage instructions
- Test suite with pytest
- Troubleshooting guide
- Installation instructions

### Technical
- Python 3.8+ support
- Dependencies: pandas >= 2.0.0, openpyxl >= 3.1.0, tqdm >= 4.65.0
- Proper column letter conversion using openpyxl utilities
- Error handling for file operations
- Type-safe comparisons

## [Unreleased]

### Planned
- Multi-sheet reconciliation in single run
- CSV output format option
- HTML report generation
- Column filtering/exclusion
- Row filtering/exclusion
- Parallel processing for very large files
- Web interface
- API endpoint support

---

[1.0.0]: https://github.com/yourusername/excel-reconciler/releases/tag/v1.0.0
