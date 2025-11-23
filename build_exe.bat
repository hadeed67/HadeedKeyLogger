@echo off
setlocal enabledelayedexpansion

echo ========================================
echo Hkeylogger - Build Script
echo ========================================
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found!
    pause
    exit /b 1
)

REM Clean
echo [1/3] Cleaning...
if exist "build" rmdir /s /q "build" 2>nul
if exist "dist" rmdir /s /q "dist" 2>nul
if exist "__pycache__" rmdir /s /q "__pycache__" 2>nul
echo Done.
echo.

REM Install
echo [2/3] Installing dependencies...
pip install pynput Pillow pyinstaller --quiet --upgrade
echo Done.
echo.

REM Build
echo [3/3] Building executable...
echo This will take 2-5 minutes...
echo.

REM Use spec file for better control
pyinstaller --clean --noconfirm Hkeylogger.spec

if errorlevel 1 (
    echo.
    echo Spec file build failed, trying direct method...
    pyinstaller --onefile --windowed --name "Hkeylogger" --icon=logo.png --add-data "logo.png;." --clean --noconfirm --collect-all pynput --collect-all PIL Hkl.py
)

echo.
if exist "dist\Hkeylogger.exe" (
    echo ========================================
    echo SUCCESS! Build completed!
    echo ========================================
    echo.
    echo Executable: dist\Hkeylogger.exe
    echo.
    for %%A in ("dist\Hkeylogger.exe") do echo Size: %%~zA bytes
    echo.
) else (
    echo ========================================
    echo ERROR: Build failed!
    echo ========================================
    echo.
    echo Check error messages above.
    echo.
    echo Troubleshooting:
    echo 1. Make sure Python is installed
    echo 2. Run: pip install -r requirements.txt
    echo 3. Check if Hkl.py has syntax errors
    echo.
)

pause
