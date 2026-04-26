@echo off
REM Excel Reconciler - Easy Run Script (Windows)
REM Double-click this file to run the reconciler

echo ========================================
echo Excel Reconciler
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed
    echo Please run install_dependencies.bat first
    pause
    exit /b 1
)

echo This tool compares two Excel files cell by cell.
echo.

REM Get input files
set /p FILE1="Enter path to first Excel file: "
set /p FILE2="Enter path to second Excel file: "
set /p OUTPUT="Enter path for output report (e.g., report.xlsx): "
set /p SHEET="Enter sheet name to compare: "

echo.
echo Optional settings (press Enter to use defaults):
set /p NAME1="Display name for first file [File 1]: "
set /p NAME2="Display name for second file [File 2]: "
set /p TOL="Tolerance for numeric comparison [0.000000001]: "

REM Set defaults if empty
if "%NAME1%"=="" set NAME1=File 1
if "%NAME2%"=="" set NAME2=File 2
if "%TOL%"=="" set TOL=1e-9

echo.
echo ========================================
echo Running reconciliation...
echo ========================================
echo.

REM Build command
set CMD=python reconcile_excel.py --file1 "%FILE1%" --file2 "%FILE2%" --output_file "%OUTPUT%" --sheet_name "%SHEET%" --name_file1 "%NAME1%" --name_file2 "%NAME2%" --tolerance %TOL%

REM Run the reconciler
%CMD%

echo.
echo ========================================
echo Done!
echo ========================================
echo.
pause
