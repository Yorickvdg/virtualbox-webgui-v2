@echo off
setlocal enabledelayedexpansion
title Install Python Requirements - VirtualBox Monitor V2

echo.
echo ============================================================
echo   VirtualBox Monitor V2 - Python Requirements Installer
echo ============================================================
echo.

cd /d "%~dp0" || exit /b 1

:: Try Python 3.13 first, then fall back to py launcher or PATH
set PYTHON=
for %%P in (
    "C:\Users\Skylake\AppData\Local\Programs\Python\Python313\python.exe"
    "C:\Users\Skylake\AppData\Local\Programs\Python\Python312\python.exe"
) do (
    if not defined PYTHON if exist %%P set PYTHON=%%~P
)

if not defined PYTHON (
    where py >nul 2>&1 && set PYTHON=py
)
if not defined PYTHON (
    where python >nul 2>&1 && set PYTHON=python
)
if not defined PYTHON (
    echo [ERROR] Python 3.12 or newer not found.
    echo Download Python from https://python.org
    echo.
    pause
    exit /b 1
)

echo [1/4] Python found: %PYTHON%
"%PYTHON%" --version
echo.

echo [2/4] Checking minimum version (3.12+)...
"%PYTHON%" -c "import sys; assert sys.version_info >= (3,12), 'Need Python 3.12+'" 2>nul
if errorlevel 1 (
    echo [ERROR] Python 3.12 or newer is required.
    pause
    exit /b 1
)
echo OK: version check passed
echo.

echo [3/4] Upgrading pip...
"%PYTHON%" -m pip install --upgrade pip --quiet
if errorlevel 1 (
    echo WARNING: pip upgrade had issues, continuing...
) else (
    echo OK: pip upgraded
)
echo.

echo [4/4] Installing dependencies from requirements.txt...
if not exist "requirements.txt" (
    echo [ERROR] requirements.txt not found in %cd%
    pause
    exit /b 1
)

"%PYTHON%" -m pip install -r requirements.txt
if errorlevel 1 (
    echo.
    echo [ERROR] Installation failed. Check your internet connection.
    pause
    exit /b 1
)
echo.

"%PYTHON%" -c "import flask; print('OK: Flask ' + flask.__version__)" 2>nul || echo WARNING: Flask verification failed
"%PYTHON%" -c "import flask_cors; print('OK: Flask-CORS installed')" 2>nul || echo WARNING: Flask-CORS verification failed
echo.

echo ============================================================
echo   INSTALLATION COMPLETE
echo ============================================================
echo.
echo You can now run: start.bat
echo Dashboard will be at: http://localhost:5000
echo.

pause
