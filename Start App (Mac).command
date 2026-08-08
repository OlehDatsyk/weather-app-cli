#!/bin/bash

# ==============================================================
#  Weather App CLI - macOS Launcher
#  Double-click this file in Finder to set up and run the app.
# ==============================================================

# Move into the folder this script lives in, no matter where it's launched from.
cd "$(dirname "$0")" || exit 1

echo "=============================================================="
echo "  Weather App CLI - macOS Launcher (Was made by Oleh Datsyk)"
echo "=============================================================="
echo ""

# -----------------------------------------------------------------
# Keep the Terminal window open on exit, whether we succeed or fail
# -----------------------------------------------------------------
pause_and_exit() {
    echo ""
    read -n 1 -s -r -p "Press any key to close this window..."
    echo ""
    exit "$1"
}

# -----------------------------------------------------------------
# 1. Verify Python is installed
# -----------------------------------------------------------------
echo "[1/5] Checking for Python..."

PYTHON_CMD=""
if command -v python3 >/dev/null 2>&1; then
    PYTHON_CMD="python3"
elif command -v python >/dev/null 2>&1; then
    PYTHON_CMD="python"
fi

if [ -z "$PYTHON_CMD" ]; then
    echo ""
    echo "[ERROR] Python was not found on this system."
    echo ""
    echo "Please install Python 3.12 or later from:"
    echo "    https://www.python.org/downloads/"
    echo ""
    echo "See INSTRUCTION.md, Section 2, for step-by-step help."
    pause_and_exit 1
fi

PYVER=$("$PYTHON_CMD" --version 2>&1)
echo "      Found $PYVER"
echo ""

# -----------------------------------------------------------------
# 2. Create the virtual environment if it doesn't already exist
# -----------------------------------------------------------------
echo "[2/5] Checking for virtual environment..."
if [ ! -f "venv/bin/activate" ]; then
    echo "      No virtual environment found. Creating one now..."
    "$PYTHON_CMD" -m venv venv
    if [ $? -ne 0 ]; then
        echo ""
        echo "[ERROR] Failed to create the virtual environment."
        echo "Please see the Troubleshooting section in INSTRUCTION.md."
        pause_and_exit 1
    fi
    echo "      Virtual environment created successfully."
else
    echo "      Virtual environment already exists."
fi
echo ""

# -----------------------------------------------------------------
# 3. Activate the virtual environment
# -----------------------------------------------------------------
echo "[3/5] Activating virtual environment..."
# shellcheck disable=SC1091
source "venv/bin/activate"
if [ $? -ne 0 ]; then
    echo ""
    echo "[ERROR] Failed to activate the virtual environment."
    echo "Please see the Troubleshooting section in INSTRUCTION.md."
    pause_and_exit 1
fi
echo "      Virtual environment activated."
echo ""

# -----------------------------------------------------------------
# 4. Install any missing dependencies
# -----------------------------------------------------------------
echo "[4/5] Checking / installing dependencies from requirements.txt..."
if [ ! -f "requirements.txt" ]; then
    echo ""
    echo "[ERROR] requirements.txt was not found in this folder."
    echo "Make sure this script is located inside the weather-app-cli project folder."
    pause_and_exit 1
fi

python -m pip install --disable-pip-version-check -q -r requirements.txt
if [ $? -ne 0 ]; then
    echo ""
    echo "[ERROR] Failed to install one or more dependencies."
    echo "Check your internet connection and try again."
    echo "Please see the Troubleshooting section in INSTRUCTION.md."
    pause_and_exit 1
fi
echo "      Dependencies are installed and up to date."
echo ""

# -----------------------------------------------------------------
# 5. Verify the .env file exists and looks configured
# -----------------------------------------------------------------
echo "[5/5] Checking for .env configuration file..."
if [ ! -f ".env" ]; then
    echo ""
    echo "[WARNING] No .env file was found."
    if [ -f ".env.example" ]; then
        echo "      Creating .env from .env.example..."
        cp ".env.example" ".env"
        echo ""
        echo "A new .env file has been created for you."
        echo "You MUST open it and add your real OpenWeatherMap API key"
        echo "before the app will work."
        echo ""
        echo "See INSTRUCTION.md, Sections 11 and 12, for how to get a"
        echo "free API key."
        pause_and_exit 1
    else
        echo ""
        echo "[ERROR] Neither .env nor .env.example was found."
        echo "Please see INSTRUCTION.md, Section 11."
        pause_and_exit 1
    fi
fi

if grep -q "OPENWEATHER_API_KEY=your_api_key_here" ".env" 2>/dev/null; then
    echo ""
    echo "[WARNING] Your .env file still contains the placeholder API key."
    echo "Please open .env and replace \"your_api_key_here\" with your real"
    echo "OpenWeatherMap API key before running the app."
    echo ""
    echo "See INSTRUCTION.md, Section 12, for how to get a free API key."
    pause_and_exit 1
fi
echo "      .env file found and appears configured."
echo ""

# -----------------------------------------------------------------
# Launch the application
# -----------------------------------------------------------------
echo "============================================"
echo "  Starting Weather App CLI..."
echo "============================================"
echo ""
python main.py
APP_EXIT_CODE=$?

# -----------------------------------------------------------------
# Keep the window open if the app exited due to an error
# -----------------------------------------------------------------
if [ $APP_EXIT_CODE -ne 0 ]; then
    echo ""
    echo "============================================"
    echo "  The application exited with an error."
    echo "  See the messages above, and check the"
    echo "  Troubleshooting section in INSTRUCTION.md."
    echo "============================================"
    pause_and_exit 1
fi

echo ""
echo "Application closed normally."
pause_and_exit 0
