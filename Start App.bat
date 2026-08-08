@echo off
setlocal enabledelayedexpansion
title Weather App CLI - Launcher
cd /d "%~dp0"

echo ================================================================
echo   Weather App CLI - Windows Launcher (Was made by Oleh Datsyk)
echo ================================================================
echo.

REM -----------------------------------------------------------------
REM 1. Verify Python is installed and available on PATH
REM -----------------------------------------------------------------
echo [1/5] Checking for Python...
where python >nul 2>&1
if errorlevel 1 (
    echo.
    echo [ERROR] Python was not found on this system.
    echo.
    echo Please install Python 3.12 or later from:
    echo     https://www.python.org/downloads/
    echo.
    echo IMPORTANT: During installation, check the box that says
    echo "Add python.exe to PATH" before clicking Install Now.
    echo.
    echo See INSTRUCTION.md, Section 2, for step-by-step help.
    echo.
    pause
    exit /b 1
)
for /f "tokens=2" %%v in ('python --version 2^>^&1') do set PYVER=%%v
echo       Found Python %PYVER%
echo.

REM -----------------------------------------------------------------
REM 2. Create the virtual environment if it doesn't already exist
REM -----------------------------------------------------------------
echo [2/5] Checking for virtual environment...
if not exist "venv\Scripts\activate.bat" (
    echo       No virtual environment found. Creating one now...
    python -m venv venv
    if errorlevel 1 (
        echo.
        echo [ERROR] Failed to create the virtual environment.
        echo Please see the Troubleshooting section in INSTRUCTION.md.
        echo.
        pause
        exit /b 1
    )
    echo       Virtual environment created successfully.
) else (
    echo       Virtual environment already exists.
)
echo.

REM -----------------------------------------------------------------
REM 3. Activate the virtual environment
REM -----------------------------------------------------------------
echo [3/5] Activating virtual environment...
call "venv\Scripts\activate.bat"
if errorlevel 1 (
    echo.
    echo [ERROR] Failed to activate the virtual environment.
    echo Please see the Troubleshooting section in INSTRUCTION.md.
    echo.
    pause
    exit /b 1
)
echo       Virtual environment activated.
echo.

REM -----------------------------------------------------------------
REM 4. Install any missing dependencies
REM -----------------------------------------------------------------
echo [4/5] Checking / installing dependencies from requirements.txt...
if not exist "requirements.txt" (
    echo.
    echo [ERROR] requirements.txt was not found in this folder.
    echo Make sure this script is located inside the weather-app-cli project folder.
    echo.
    pause
    exit /b 1
)
python -m pip install --disable-pip-version-check -q -r requirements.txt
if errorlevel 1 (
    echo.
    echo [ERROR] Failed to install one or more dependencies.
    echo Check your internet connection and try again.
    echo Please see the Troubleshooting section in INSTRUCTION.md.
    echo.
    pause
    exit /b 1
)
echo       Dependencies are installed and up to date.
echo.

REM -----------------------------------------------------------------
REM 5. Verify the .env file exists and looks configured
REM -----------------------------------------------------------------
echo [5/5] Checking for .env configuration file...
if not exist ".env" (
    echo.
    echo [WARNING] No .env file was found.
    if exist ".env.example" (
        echo       Creating .env from .env.example...
        copy /y ".env.example" ".env" >nul
        echo.
        echo A new .env file has been created for you.
        echo You MUST open it and add your real OpenWeatherMap API key
        echo before the app will work.
        echo.
        echo See INSTRUCTION.md, Sections 11 and 12, for how to get a
        echo free API key.
        echo.
        pause
        exit /b 1
    ) else (
        echo.
        echo [ERROR] Neither .env nor .env.example was found.
        echo Please see INSTRUCTION.md, Section 11.
        echo.
        pause
        exit /b 1
    )
)

findstr /C:"OPENWEATHER_API_KEY=your_api_key_here" ".env" >nul 2>&1
if not errorlevel 1 (
    echo.
    echo [WARNING] Your .env file still contains the placeholder API key.
    echo Please open .env and replace "your_api_key_here" with your real
    echo OpenWeatherMap API key before running the app.
    echo.
    echo See INSTRUCTION.md, Section 12, for how to get a free API key.
    echo.
    pause
    exit /b 1
)
echo       .env file found and appears configured.
echo.

REM -----------------------------------------------------------------
REM Launch the application
REM -----------------------------------------------------------------
echo ============================================
echo   Starting Weather App CLI...
echo ============================================
echo.
python main.py

REM -----------------------------------------------------------------
REM Keep the window open if the app exited due to an error
REM -----------------------------------------------------------------
if errorlevel 1 (
    echo.
    echo ============================================
    echo   The application exited with an error.
    echo   See the messages above, and check the
    echo   Troubleshooting section in INSTRUCTION.md.
    echo ============================================
    pause
    exit /b 1
)

echo.
echo Application closed normally.
pause
