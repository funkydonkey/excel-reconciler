@echo off
REM Creates desktop distribution package for Excel Reconciler

set PACKAGE_NAME=excel-reconciler-desktop
set VERSION=1.0.0
set OUTPUT_FILE=%PACKAGE_NAME%-%VERSION%.zip

echo ========================================
echo Creating Desktop Package
echo ========================================
echo.

REM Remove old package if exists
if exist "%OUTPUT_FILE%" (
    echo Removing old package...
    del "%OUTPUT_FILE%"
)

REM Create temporary directory
set TEMP_DIR=%TEMP%\excel-reconciler-build
set PACKAGE_DIR=%TEMP_DIR%\%PACKAGE_NAME%

if exist "%TEMP_DIR%" rmdir /s /q "%TEMP_DIR%"
mkdir "%PACKAGE_DIR%"

echo Copying files...

REM Copy desktop files
copy desktop\reconcile_excel.py "%PACKAGE_DIR%\" >nul
copy desktop\install_dependencies.bat "%PACKAGE_DIR%\" >nul
copy desktop\install_dependencies.sh "%PACKAGE_DIR%\" >nul
copy desktop\run_reconciler.bat "%PACKAGE_DIR%\" >nul
copy desktop\run_reconciler.sh "%PACKAGE_DIR%\" >nul
copy desktop\README_DESKTOP.md "%PACKAGE_DIR%\README.md" >nul

REM Copy license
copy LICENSE "%PACKAGE_DIR%\" >nul

echo Creating ZIP archive...

REM Create ZIP using PowerShell (Windows 10+)
powershell -Command "Compress-Archive -Path '%PACKAGE_DIR%' -DestinationPath '%OUTPUT_FILE%' -Force"

REM Clean up
rmdir /s /q "%TEMP_DIR%"

echo.
echo ========================================
echo Package created: %OUTPUT_FILE%
echo ========================================
echo.
echo Users can download this ZIP file, extract it,
echo and follow the README.md instructions inside.
echo.
pause
