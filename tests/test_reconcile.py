"""
Unit tests for Excel reconciliation script.

To run tests:
    pip install pytest
    pytest tests/test_reconcile.py -v
"""

import pytest
import pandas as pd
import os
import sys
from pathlib import Path

# Add parent directory to path to import the reconcile script
sys.path.insert(0, str(Path(__file__).parent.parent / "scripts"))
from reconcile_excel import get_difference_description, reconcile_excel_files


class TestDifferenceDescription:
    """Test the difference description generation."""

    def test_both_none(self):
        """Test when both values are None."""
        result = get_difference_description(None, None, "File1", "File2")
        assert "Both empty" in result

    def test_missing_in_first(self):
        """Test when value missing in first file."""
        result = get_difference_description(None, "value", "File1", "File2")
        assert "Missing in File1" in result
        assert "present in File2" in result

    def test_missing_in_second(self):
        """Test when value missing in second file."""
        result = get_difference_description("value", None, "File1", "File2")
        assert "Present in File1" in result
        assert "missing in File2" in result

    def test_numeric_difference(self):
        """Test numeric value differences."""
        result = get_difference_description(100.0, 105.0, "File1", "File2")
        assert "Numeric difference" in result
        assert "5.000000" in result  # Difference value
        assert "%" in result  # Percentage

    def test_text_difference(self):
        """Test text value differences."""
        result = get_difference_description("Alice", "Bob", "File1", "File2")
        assert "Text differs" in result
        assert "5" in result  # Length of "Alice"
        assert "3" in result  # Length of "Bob"

    def test_type_mismatch(self):
        """Test when types don't match."""
        result = get_difference_description(100, "100", "File1", "File2")
        assert "Type mismatch" in result


class TestReconciliation:
    """Integration tests for full reconciliation process."""

    @pytest.fixture
    def temp_excel_files(self, tmp_path):
        """Create temporary Excel files for testing."""
        file1 = tmp_path / "file1.xlsx"
        file2 = tmp_path / "file2.xlsx"
        output = tmp_path / "output.xlsx"

        # Create first file
        df1 = pd.DataFrame({
            'A': [1, 2, 3],
            'B': ['Alice', 'Bob', 'Carol'],
            'C': [100.0, 200.0, 300.0]
        })
        df1.to_excel(file1, sheet_name='Sheet1', index=False, header=False)

        # Create second file with differences
        df2 = pd.DataFrame({
            'A': [1, 2, 3],
            'B': ['Alice', 'Bob', 'David'],  # Changed Carol to David
            'C': [100.0, 201.0, 300.0]       # Changed 200.0 to 201.0
        })
        df2.to_excel(file2, sheet_name='Sheet1', index=False, header=False)

        return file1, file2, output

    def test_successful_reconciliation(self, temp_excel_files, capsys):
        """Test a successful reconciliation with known differences."""
        file1, file2, output = temp_excel_files

        reconcile_excel_files(
            str(file1),
            str(file2),
            str(output),
            'Sheet1',
            'File1',
            'File2'
        )

        # Check output file was created
        assert output.exists()

        # Check console output
        captured = capsys.readouterr()
        assert "Reconciliation Complete" in captured.out
        assert "Discrepancies found" in captured.out

        # Load and verify output file
        report_summary = pd.read_excel(output, sheet_name='Summary', header=None)
        report_diffs = pd.read_excel(output, sheet_name='Differences')

        # Should have differences in cells B3 and C2
        assert len(report_diffs) == 2

    def test_identical_files(self, tmp_path, capsys):
        """Test reconciliation of identical files."""
        file1 = tmp_path / "identical1.xlsx"
        file2 = tmp_path / "identical2.xlsx"
        output = tmp_path / "output.xlsx"

        # Create identical files
        df = pd.DataFrame({'A': [1, 2], 'B': [3, 4]})
        df.to_excel(file1, sheet_name='Sheet1', index=False, header=False)
        df.to_excel(file2, sheet_name='Sheet1', index=False, header=False)

        reconcile_excel_files(
            str(file1),
            str(file2),
            str(output),
            'Sheet1'
        )

        captured = capsys.readouterr()
        assert "No discrepancies found" in captured.out or "match perfectly" in captured.out

    def test_floating_point_tolerance(self, tmp_path):
        """Test that floating-point tolerance works correctly."""
        file1 = tmp_path / "float1.xlsx"
        file2 = tmp_path / "float2.xlsx"
        output = tmp_path / "output.xlsx"

        # Create files with very small differences
        df1 = pd.DataFrame({'A': [1.0000000001]})
        df2 = pd.DataFrame({'A': [1.0000000002]})
        df1.to_excel(file1, sheet_name='Sheet1', index=False, header=False)
        df2.to_excel(file2, sheet_name='Sheet1', index=False, header=False)

        # Should not report differences with default tolerance
        reconcile_excel_files(
            str(file1),
            str(file2),
            str(output),
            'Sheet1',
            tolerance=1e-9
        )

        report_diffs = pd.read_excel(output, sheet_name='Differences')
        assert len(report_diffs) == 0  # No differences with tight tolerance

    def test_missing_sheet_error(self, tmp_path, capsys):
        """Test error handling for missing sheet."""
        file1 = tmp_path / "file1.xlsx"
        file2 = tmp_path / "file2.xlsx"
        output = tmp_path / "output.xlsx"

        df = pd.DataFrame({'A': [1, 2]})
        df.to_excel(file1, sheet_name='Sheet1', index=False)
        df.to_excel(file2, sheet_name='Sheet1', index=False)

        # Try to reconcile non-existent sheet
        reconcile_excel_files(
            str(file1),
            str(file2),
            str(output),
            'NonExistentSheet'
        )

        captured = capsys.readouterr()
        assert "Error" in captured.out


if __name__ == "__main__":
    pytest.main([__file__, "-v"])
