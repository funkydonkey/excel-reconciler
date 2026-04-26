# Examples Directory

This directory contains sample Excel files for testing the reconciler.

## Sample Files

To test the reconciler, you can create simple Excel files:

### file1.xlsx
Create a basic Excel file with some data:
```
   A    B      C
1  ID   Name   Value
2  1    Alice  100.0
3  2    Bob    200.5
4  3    Carol  300.0
```

### file2.xlsx
Create a similar file with some intentional differences:
```
   A    B      C
1  ID   Name   Value
2  1    Alice  100.0
3  2    Bob    201.5   <- Changed from 200.5
4  3    David  300.0   <- Changed from Carol
5  4    Eve    400.0   <- New row
```

## Running the Example

```bash
python scripts/reconcile_excel.py \
  --file_dhos examples/file1.xlsx \
  --file_temp examples/file2.xlsx \
  --output_file examples/output_report.xlsx \
  --sheet_name Sheet1 \
  --name_dhos "Original" \
  --name_temp "Updated"
```

## Expected Output

The report should show:
- Cell C3: Numeric difference of 1.0 (0.50%)
- Cell B4: Text differs (Carol vs David)
- Cell A5, B5, C5: Missing in Original, present in Updated

Total: 5 discrepancies
Match rate: ~86%
