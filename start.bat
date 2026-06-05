@echo off
title VirtualBox Monitor V2
cd /d "%~dp0"

echo.
echo  VirtualBox Monitor V2
echo  =====================
echo.

:: Auto-detect Python 3.12+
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
    echo  [ERROR] Python 3.12+ not found.
    echo  Run install.bat first or install Python from https://python.org
    pause
    exit /b 1
)

echo  Installing/updating dependencies...
"%PYTHON%" -m pip install -q -r requirements.txt

echo.
echo  Dashboard starting at http://localhost:5000
echo  Press Ctrl+C to stop.
echo.

"%PYTHON%" app.py

pause
