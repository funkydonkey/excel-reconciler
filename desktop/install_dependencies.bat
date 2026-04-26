@echo off
REM Excel Reconciler - Dependency Installation (Windows)
REM This script installs required Python packages

echo ========================================
echo Excel Reconciler - Installing Dependencies
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please download and install Python from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation
    pause
    exit /b 1
)

echo Python found. Installing dependencies...
echo.

REM Install requirements
python -m pip install --upgrade pip
python -m pip install pandas>=2.0.0 openpyxl>=3.1.0 tqdm>=4.65.0

if errorlevel 1 (
    echo.
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo You can now use run_reconciler.bat to compare Excel files
echo.
pause
