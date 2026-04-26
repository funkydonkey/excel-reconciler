import pandas as pd
from openpyxl import Workbook
from openpyxl.styles import PatternFill, Font, Alignment
from openpyxl.utils import get_column_letter
import argparse
import os
from tqdm import tqdm


def get_difference_description(val1, val2, name_file1, name_file2):
    """Generate a human-readable description of the difference."""
    if val1 is None and val2 is None:
        return "Both empty (should not appear)"
    elif val1 is None:
        return f"Missing in {name_file1}, present in {name_file2}"
    elif val2 is None:
        return f"Present in {name_file1}, missing in {name_file2}"
    elif isinstance(val1, (int, float)) and isinstance(val2, (int, float)):
        diff = abs(float(val1) - float(val2))
        pct_diff = (diff / abs(float(val1)) * 100) if val1 != 0 else 0
        return f"Numeric difference: {diff:.6f} ({pct_diff:.2f}%)"
    elif isinstance(val1, str) and isinstance(val2, str):
        return f"Text differs (length: {len(val1)} vs {len(val2)})"
    else:
        return f"Type mismatch: {type(val1).__name__} vs {type(val2).__name__}"


def reconcile_excel_files(file1, file2, output_file, sheet_name,
                         name_file1="File 1", name_file2="File 2",
                         tolerance=1e-9):
    """
    Reconcile two Excel files cell by cell and generate a detailed report.

    Args:
        file1: Path to first Excel file
        file2: Path to second Excel file
        output_file: Path for output report
        sheet_name: Sheet name to compare
        name_file1: Display name for first file
        name_file2: Display name for second file
        tolerance: Floating-point comparison tolerance
    """
    # Read data from both Excel files
    try:
        df1 = pd.read_excel(file1, sheet_name=sheet_name, header=None)
        df2 = pd.read_excel(file2, sheet_name=sheet_name, header=None)
    except FileNotFoundError as e:
        print(f"Error: One of the input files not found: {e}")
        return
    except Exception as e:
        print(f"Error reading Excel files: {e}")
        return

    # Prepare for discrepancies
    discrepancies = []
    max_rows = max(df1.shape[0], df2.shape[0])
    max_cols = max(df1.shape[1], df2.shape[1])
    total_cells = max_rows * max_cols

    # Create a new workbook for the report
    wb_report = Workbook()
    ws_report = wb_report.active
    ws_report.title = "Differences"

    # Create header row with formatting
    headers = ["Cell Address", f"Value in {name_file1}", f"Value in {name_file2}", "Difference Type"]
    ws_report.append(headers)

    # Format header row
    header_fill = PatternFill(start_color="366092", end_color="366092", fill_type="solid")
    header_font = Font(bold=True, color="FFFFFF")
    for col_num, header in enumerate(headers, 1):
        cell = ws_report.cell(row=1, column=col_num)
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal="center", vertical="center")

    # Compare cell by cell with progress bar
    print(f"Comparing {total_cells:,} cells...")
    row_fill = PatternFill(start_color="FFE6E6", end_color="FFE6E6", fill_type="solid")

    for r in tqdm(range(max_rows), desc="Processing rows", unit="row"):
        for c in range(max_cols):
            # Use proper column letter conversion
            cell_address = f"{get_column_letter(c + 1)}{r + 1}"

            val1 = df1.iloc[r, c] if r < df1.shape[0] and c < df1.shape[1] else None
            val2 = df2.iloc[r, c] if r < df2.shape[0] and c < df2.shape[1] else None

            # Normalize None and empty strings for comparison
            if pd.isna(val1):
                val1 = None
            if pd.isna(val2):
                val2 = None

            # Skip if both are None
            if val1 is None and val2 is None:
                continue

            # Convert numbers to a consistent string representation for comparison if they are very close
            # This helps with floating point inaccuracies.
            try:
                if isinstance(val1, (int, float)) and isinstance(val2, (int, float)):
                    if abs(float(val1) - float(val2)) < tolerance:
                        continue  # Consider them equal if within tolerance
            except (ValueError, TypeError):
                pass  # Not convertible to float, proceed with direct comparison

            if str(val1) != str(val2):  # Compare as strings for consistency after float check
                diff_description = get_difference_description(val1, val2, name_file1, name_file2)

                discrepancies.append({
                    "Cell Address": cell_address,
                    name_file1: val1,
                    name_file2: val2,
                    "Difference Type": diff_description
                })

                # Add row to report with formatting
                row_num = ws_report.max_row + 1
                ws_report.append([cell_address, str(val1), str(val2), diff_description])

                # Apply light red background to difference rows
                for col_num in range(1, 5):
                    ws_report.cell(row=row_num, column=col_num).fill = row_fill

    # Auto-adjust column widths
    for col_num, col_letter in enumerate([get_column_letter(i) for i in range(1, 5)], 1):
        max_length = 0
        for row in ws_report.iter_rows(min_col=col_num, max_col=col_num):
            for cell in row:
                if cell.value:
                    max_length = max(max_length, len(str(cell.value)))
        adjusted_width = min(max_length + 2, 50)  # Cap at 50 characters
        ws_report.column_dimensions[col_letter].width = adjusted_width

    # Add summary sheet
    ws_summary = wb_report.create_sheet("Summary", 0)
    summary_data = [
        ["Reconciliation Summary", ""],
        ["", ""],
        ["First File", name_file1],
        ["Second File", name_file2],
        ["Sheet Name", sheet_name],
        ["", ""],
        ["Total Cells Compared", f"{total_cells:,}"],
        ["Discrepancies Found", f"{len(discrepancies):,}"],
        ["Cells Matched", f"{total_cells - len(discrepancies):,}"],
        ["Match Rate", f"{((total_cells - len(discrepancies)) / total_cells * 100):.2f}%"],
        ["Tolerance Used", f"{tolerance}"],
    ]

    for row_data in summary_data:
        ws_summary.append(row_data)

    # Format summary sheet
    title_font = Font(bold=True, size=14)
    ws_summary['A1'].font = title_font

    # Bold the labels
    label_font = Font(bold=True)
    for row in [3, 4, 5, 7, 8, 9, 10, 11]:
        ws_summary[f'A{row}'].font = label_font

    # Auto-adjust summary column widths
    for col_letter in ['A', 'B']:
        max_length = 0
        for row in ws_summary.iter_rows(min_col=ord(col_letter)-64, max_col=ord(col_letter)-64):
            for cell in row:
                if cell.value:
                    max_length = max(max_length, len(str(cell.value)))
        ws_summary.column_dimensions[col_letter].width = max_length + 2

    # Save the discrepancies report
    try:
        wb_report.save(output_file)
    except Exception as e:
        print(f"Error saving output file: {e}")
        return

    # Print summary
    print(f"\n{'='*60}")
    print(f"Reconciliation Complete")
    print(f"{'='*60}")
    print(f"Report saved to: {output_file}")
    print(f"\nTotal cells compared: {total_cells:,}")
    print(f"Discrepancies found:  {len(discrepancies):,}")
    print(f"Cells matched:        {total_cells - len(discrepancies):,}")
    print(f"Match rate:           {((total_cells - len(discrepancies)) / total_cells * 100):.2f}%")

    if discrepancies:
        print(f"\n{'='*60}")
        print("Sample Discrepancies (first 10):")
        print(f"{'='*60}")
        for i, diff in enumerate(discrepancies[:10], 1):
            print(f"\n{i}. Cell {diff['Cell Address']}")
            print(f"   {name_file1}: {diff[name_file1]}")
            print(f"   {name_file2}: {diff[name_file2]}")
            print(f"   → {diff['Difference Type']}")

        if len(discrepancies) > 10:
            print(f"\n... and {len(discrepancies) - 10} more differences")
            print(f"See '{output_file}' for complete report")
    else:
        print("\n✓ No discrepancies found - files match perfectly!")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description='Reconcile two Excel files cell by cell.',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  Basic usage:
    python reconcile_excel.py --file1 source.xlsx --file2 target.xlsx \\
      --output_file report.xlsx --sheet_name Sheet1

  With custom names and tolerance:
    python reconcile_excel.py --file1 data1.xlsx --file2 data2.xlsx \\
      --output_file differences.xlsx --sheet_name "Q1 Data" \\
      --name_file1 "Production" --name_file2 "Staging" --tolerance 0.001
        """
    )
    parser.add_argument('--file1', required=True,
                       help='Path to the first Excel file.')
    parser.add_argument('--file2', required=True,
                       help='Path to the second Excel file.')
    parser.add_argument('--output_file', required=True,
                       help='Path for the output reconciliation report Excel file.')
    parser.add_argument('--sheet_name', required=True,
                       help='Name of the sheet to reconcile in both Excel files.')
    parser.add_argument('--name_file1', default="File 1",
                       help='Logical name for the first Excel file (for reporting). Default: "File 1"')
    parser.add_argument('--name_file2', default="File 2",
                       help='Logical name for the second Excel file (for reporting). Default: "File 2"')
    parser.add_argument('--tolerance', type=float, default=1e-9,
                       help='Tolerance for floating-point comparison. Default: 1e-9')

    args = parser.parse_args()

    reconcile_excel_files(
        args.file1,
        args.file2,
        args.output_file,
        args.sheet_name,
        args.name_file1,
        args.name_file2,
        args.tolerance
    )
