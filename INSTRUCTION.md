# INSTRUCTION.md - Weather App CLI: Complete Beginner's Guide

Welcome! This guide assumes you have **never used Python, Git, Visual Studio Code, a terminal, virtual environments, or an API before.** Every step is spelled out. Just follow along in order - you can't skip ahead, but you also can't get lost.

By the end, you'll have a working command-line app that fetches live weather data for any city in the world.

---

## Table of Contents

1. [What You're Building](#1-what-youre-building)
2. [Installing Python](#2-installing-python)
3. [Installing Git](#3-installing-git)
4. [Installing Visual Studio Code](#4-installing-visual-studio-code)
5. [Required VS Code Extensions](#5-required-vs-code-extensions)
6. [Opening the Project](#6-opening-the-project)
7. [What Is a Terminal?](#7-what-is-a-terminal)
8. [Creating a Virtual Environment](#8-creating-a-virtual-environment)
9. [Activating the Virtual Environment](#9-activating-the-virtual-environment)
10. [Installing Dependencies](#10-installing-dependencies)
11. [Creating the .env File](#11-creating-the-env-file)
12. [Getting an OpenWeatherMap API Key](#12-getting-an-openweathermap-api-key)
13. [Running the Application](#13-running-the-application)
14. [Using Every Feature](#14-using-every-feature)
15. [Testing the Application](#15-testing-the-application)
16. [Troubleshooting](#16-troubleshooting)
17. [FAQ](#17-faq)
18. [Common Mistakes](#18-common-mistakes)
19. [Security Recommendations](#19-security-recommendations)
20. [Next Learning Steps](#20-next-learning-steps)

---

## 1. What You're Building

**Weather App CLI** is a program that runs in a terminal (a text-based window, not a graphical app). You type in a city name, and it prints back the current temperature, humidity, wind, sunrise/sunset time, and more - nicely formatted with colors and boxes.

It talks to a free weather data service called **OpenWeatherMap** over the internet to get real, live data.

You do **not** need to know how to code to get this running. Just follow each step.

---

## 2. Installing Python

Python is the programming language this project is written in. Your computer needs it installed to run the app.

### Windows

1. Go to **https://www.python.org/downloads/**
2. Click the big yellow **"Download Python 3.x.x"** button.
3. Run the downloaded installer.
4. **Important:** On the very first installer screen, check the box that says **"Add python.exe to PATH"** at the bottom before clicking "Install Now." This step is easy to miss and causes most beginner problems later.
5. Click **Install Now** and wait for it to finish.
6. Click **Close**.

### macOS

1. Go to **https://www.python.org/downloads/**
2. Click **"Download Python 3.x.x"** (macOS installer, a `.pkg` file).
3. Open the downloaded `.pkg` file and click through the installer (Continue -> Continue -> Agree -> Install).
4. Enter your Mac password if prompted.
5. Click **Close** when done.

### Verify Python Installed Correctly

- **Windows:** Open the **Start Menu**, type `cmd`, press Enter to open Command Prompt, then type:
  ```
  python --version
  ```
- **macOS:** Open **Terminal** (press `Cmd + Space`, type "Terminal", press Enter), then type:
  ```
  python3 --version
  ```

You should see something like `Python 3.12.x`. If you see an error instead, see [Troubleshooting](#16-troubleshooting).

---

## 3. Installing Git

Git is a tool for downloading and managing code projects. You may not strictly need it if you already have the project folder, but it's required if you ever want to clone this project from GitHub or contribute changes back.

### Windows

1. Go to **https://git-scm.com/download/win**
2. The download should start automatically. Run the installer.
3. Click **Next** through all the default options (the defaults are fine for beginners) and then **Install**.
4. Click **Finish**.

### macOS

1. Open **Terminal** (`Cmd + Space`, type "Terminal", press Enter).
2. Type:
   ```
   git --version
   ```
3. If Git isn't installed, macOS will automatically prompt you to install the "Command Line Developer Tools." Click **Install** and wait for it to finish.

### Verify Git Installed Correctly

In your terminal / Command Prompt, type:
```
git --version
```
You should see something like `git version 2.4x.x`.

---

## 4. Installing Visual Studio Code

Visual Studio Code (VS Code) is a free code editor - think of it like a more powerful version of Notepad, designed specifically for writing and running code.

1. Go to **https://code.visualstudio.com/**
2. Click the big **Download** button (it should auto-detect Windows or Mac).
3. Run the installer.
   - **Windows:** During installation, make sure **"Add to PATH"** is checked (it's checked by default). Click through **Next -> Next -> Install -> Finish**.
   - **macOS:** Drag the **Visual Studio Code** icon into your **Applications** folder.
4. Open VS Code once to confirm it launches successfully.

---

## 5. Required VS Code Extensions

Extensions add extra features to VS Code. Install these two:

1. Open VS Code.
2. Click the **Extensions** icon in the left sidebar (it looks like four squares, one detached).
3. In the search box, type **Python** and install the extension called **"Python"** (published by Microsoft - it will have a blue checkmark).
4. Search for **Pylance** and install it (also by Microsoft) - this gives you better code suggestions and error-checking. It's often installed automatically alongside the Python extension.

That's all you need for this project.

---

## 6. Opening the Project

1. Locate the project folder on your computer - it should be a folder named something like `weather-app-cli`, containing files like `main.py`, `config.py`, `README.md`, etc.
2. Open VS Code.
3. Go to **File -> Open Folder...** (on macOS: **File -> Open...**).
4. Select the `weather-app-cli` folder and click **Open** (or **Select Folder**).
5. You should now see all the project files listed in the left-hand sidebar (Explorer panel).

---

## 7. What Is a Terminal?

A terminal (also called a "console" or "command line") is a text-based way to give your computer instructions by typing commands instead of clicking buttons. Every step from here on involves typing commands into a terminal - don't worry, each command is given to you exactly as you should type it.

**To open a terminal inside VS Code** (this is the easiest way and works identically on Windows and macOS):

1. In VS Code, go to the top menu: **Terminal -> New Terminal**.
2. A panel will open at the bottom of the VS Code window with a blinking cursor. This is your terminal.
3. Make sure it opened in your project folder - you should see something like `weather-app-cli` in the path shown in the terminal prompt.

You'll use this same terminal panel for the rest of the setup.

---

## 8. Creating a Virtual Environment

A **virtual environment** is an isolated, self-contained space for this project's Python packages, so they don't interfere with other Python projects on your computer. Think of it like a separate, clean toolbox just for this app.

In the VS Code terminal (opened in step 7), type the following command and press Enter:

**Windows:**
```
python -m venv venv
```

**macOS:**
```
python3 -m venv venv
```

This creates a new folder called `venv` inside your project. Nothing will appear to happen on screen except your cursor returning - that means it worked. This may take 10-30 seconds.

> **Note:** If a `venv` folder already exists in your project (it may have been included in the original download), you don't need to recreate it - but it's often safer to delete the old one and create a fresh one for your own machine, since virtual environments are not reliably portable between computers or operating systems.

---

## 9. Activating the Virtual Environment

"Activating" tells your terminal to use the isolated toolbox you just created instead of your computer's global Python installation.

**Windows (Command Prompt):**
```
venv\Scripts\activate
```

**Windows (PowerShell):**
```
venv\Scripts\Activate.ps1
```

**macOS (Terminal):**
```
source venv/bin/activate
```

**How to know it worked:** Your terminal prompt will now show `(venv)` at the beginning of the line, like this:
```
(venv) C:\Users\You\weather-app-cli>
```

You'll need to repeat this activation step every time you open a new terminal window to work on this project. (See [Troubleshooting](#16-troubleshooting) if you get a permissions error on Windows PowerShell.)

---

## 10. Installing Dependencies

"Dependencies" are external packages of code the app relies on (in this case: `requests`, `python-dotenv`, and `rich`). With your virtual environment **activated** (you should see `(venv)` in your prompt), type:

```
pip install -r requirements.txt
```

Press Enter and wait. You'll see a list of packages downloading and installing. When it finishes and returns you to a normal prompt with no errors, you're done.

---

## 11. Creating the .env File

The app needs a secret API key to talk to the weather service, and that key is stored in a file called `.env` (never committed to GitHub, and never shared publicly).

1. In the VS Code file explorer (left sidebar), check whether a file named `.env` already exists in the project. If it does, you can skip to step 2 below and just edit it.
2. If it doesn't exist: right-click on `.env.example` in the file explorer -> **Copy**, then right-click in the empty space below it -> **Paste**, and rename the copy to exactly `.env` (including the leading dot, with nothing after "env").
3. Open `.env` in VS Code by clicking on it.
4. You'll see a line like:
   ```
   OPENWEATHER_API_KEY=your_api_key_here
   ```
5. Leave this open - you'll replace `your_api_key_here` with your real key in the next section.

---

## 12. Getting an OpenWeatherMap API Key

An **API key** is like a personal password that lets the app fetch data from OpenWeatherMap's service on your behalf. It's free for the usage this app needs.

1. Go to **https://openweathermap.org/api**
2. Click **Sign Up** in the top right (or **Sign In** if you already have an account).
3. Fill in the sign-up form (email, username, password) and submit it.
4. Verify your email if prompted (check your inbox for a confirmation link).
5. Once logged in, click your username in the top right -> **My API keys**.
6. You'll see a default key already generated, or you can click **Generate** to create a new one. Click the **Copy** icon next to it.
7. Go back to VS Code, open your `.env` file, and replace `your_api_key_here` with the key you copied, so it looks like:
   ```
   OPENWEATHER_API_KEY=abc123yourrealkeyhere456
   ```
8. Save the file (`Ctrl + S` on Windows, `Cmd + S` on macOS).

> **Important:** New API keys can take anywhere from a few minutes to a couple of hours to activate. If you run the app immediately and get an "Invalid API key" error, this is normal - just wait a bit and try again.

---

## 13. Running the Application

With your virtual environment **activated** (`(venv)` visible in your terminal prompt) and dependencies installed, run:

**Windows:**
```
python main.py
```

**macOS:**
```
python3 main.py
```

You should see a blue welcome box, followed by a prompt: **"Enter a city name:"**

Type a city name (e.g., `London` or `New York`) and press Enter. After a moment, a green weather report panel will appear.

> **Tip:** Once your setup is complete, you can also just double-click the `Start App.bat` file (Windows) or `Start App (Mac).command` file (macOS) included in this project to launch the app without opening VS Code or typing commands. See those files' section below.

---

## 14. Using Every Feature

- **Looking up a city:** Type any city name at the prompt (e.g., `Tokyo`, `Paris`, `Cairo`). You can include a country for disambiguation if needed (e.g., `London,GB`).
- **Reading the report:** The panel shows city/country, current temperature, "feels like" temperature, min/max temperature, humidity %, pressure (hPa), wind speed and compass direction, a text weather description, sunrise/sunset times (local to that city), and when the data was fetched.
- **Looking up another city:** After each report, you'll be asked **"Look up another city? (y/n)"**. Type `y` and press Enter to search again, or `n` to exit.
- **Invalid input handling:** If you type an empty value, a single character, or something with no letters (like `123`), the app will explain the problem and let you try again without crashing.
- **Exiting anytime:** Press `Ctrl + C` at any point to force-quit the app immediately.
- **Changing units:** Open your `.env` file and change the line `WEATHER_UNITS=metric` to `imperial` (Fahrenheit, mph) or `standard` (Kelvin, m/s), save the file, and re-run the app.

---

## 15. Testing the Application

This project doesn't currently include an automated test suite (this is noted as an improvement opportunity in `PROJECT_REVIEW.md`). To manually confirm everything works:

1. **Valid city test:** Run the app and search for a well-known city (e.g., `London`). Confirm a weather report appears with sensible values.
2. **Invalid city test:** Search for a nonsense name (e.g., `zzqxnotarealcity`). Confirm you see a friendly "Not found" message rather than a crash.
3. **Empty input test:** Press Enter without typing anything. Confirm you see a validation message asking for a city name.
4. **Bad API key test (optional):** Temporarily change your `.env` key to something invalid, run the app, and confirm you see a clear "Authentication error" message rather than a crash. Then restore your real key.
5. **No internet test (optional):** Disconnect from Wi-Fi, run the app, and search for a city. Confirm you see a "Network error" message rather than a crash. Reconnect afterward.

---

## 16. Troubleshooting

**"`python` is not recognized as an internal or external command" (Windows)**
Python wasn't added to your PATH during installation. Reinstall Python from python.org and make sure to check **"Add python.exe to PATH"** on the first installer screen.

**"command not found: python" (macOS)**
On macOS, use `python3` instead of `python` for all commands in this guide.

**Running scripts is disabled on this system (Windows PowerShell activation error)**
This is a PowerShell security setting. Either:
- Use Command Prompt instead (`venv\Scripts\activate`), or
- Open PowerShell as Administrator and run: `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`, then try activating again.

**"No module named 'requests'" (or 'dotenv', or 'rich')**
Your virtual environment either isn't activated (check for `(venv)` in your prompt) or dependencies weren't installed. Re-run: `pip install -r requirements.txt` after activating.

**"Configuration error: Missing OPENWEATHER_API_KEY"**
Your `.env` file is missing, misnamed, or the key wasn't filled in. Revisit [Section 11](#11-creating-the-env-file) and [Section 12](#12-getting-an-openweathermap-api-key).

**"Invalid API key" / Authentication error, right after creating a key**
New keys take time to activate - wait 10-60 minutes and try again.

**"City not found"**
Double-check the spelling, or try adding a country code, e.g., `Paris,FR` vs `Paris,US` (Texas).

**The app window / terminal closes immediately**
You likely double-clicked a `.py` file directly instead of running it through the terminal or the provided `.bat`/`.command` startup script. Use the terminal method in [Section 13](#13-running-the-application), or the startup scripts described below.

**macOS says "'Start App (Mac).command' cannot be opened because it is from an unidentified developer"**
Right-click (or Control-click) the file -> **Open** -> click **Open** again in the dialog that appears. This only needs to be done once.

---

## 17. FAQ

**Do I need to keep the terminal open while using the app?**
Yes - this is a terminal-based (not graphical) application, so the terminal window *is* the app's interface.

**Is the API key free?**
Yes, OpenWeatherMap's free tier is more than sufficient for personal use of this app.

**Can I use this without an internet connection?**
No - the app fetches live data from an online weather service and requires internet access every time you look up a city.

**Do I need to reinstall dependencies every time I run the app?**
No - only once per computer/setup, as long as you keep the `venv` folder. You do need to re-activate the virtual environment (`Section 9`) each time you open a fresh terminal window.

**Can I share my project folder with someone else?**
Yes, but **delete the `venv` folder and your `.env` file first** (or make sure `.env` doesn't contain your real key) - see [Security Recommendations](#19-security-recommendations).

**What operating systems does this support?**
Windows and macOS are covered in this guide. It also works on Linux using the same commands as macOS (`python3`, `source venv/bin/activate`).

---

## 18. Common Mistakes

- **Forgetting to activate the virtual environment** before installing packages or running the app - always check for `(venv)` in your terminal prompt first.
- **Editing `.env.example` instead of `.env`** - your real API key belongs only in `.env`, not the example/template file.
- **Committing or sharing your `.env` file** with your real API key inside it - this file should never be pushed to GitHub or shared publicly.
- **Using `python` on macOS** where `python3` is required (macOS often has no `python` command by default).
- **Running `main.py` by double-clicking it in File Explorer/Finder** instead of through the terminal or a startup script - this often opens and instantly closes a window, making it look "broken."
- **Typing the API key with extra spaces or quotes** in the `.env` file - it should be exactly `OPENWEATHER_API_KEY=yourkeyhere`, no quotes, no spaces around the `=`.

---

## 19. Security Recommendations

- **Never commit your `.env` file to Git/GitHub.** The project's `.gitignore` already excludes it by default - don't remove that line.
- **Never paste your real API key into a chat, forum post, screenshot, or public repository.** Treat it like a password.
- **If you ever accidentally expose your key**, go back to OpenWeatherMap's **My API keys** page, delete the exposed key, and generate a new one.
- **Don't commit the `venv/` folder** to version control - it's large, machine-specific, and unnecessary (already excluded by `.gitignore`).
- **Use `.env.example`, not `.env`,** as the file you share with others or commit to git - it should only ever contain placeholder values.

---

## 20. Next Learning Steps

Once you're comfortable running this project, here are natural next steps:

1. **Learn basic Python syntax** - free resources like [Python's official tutorial](https://docs.python.org/3/tutorial/) or Codecademy's Python course.
2. **Learn Git basics** - try the interactive tutorial at [learngitbranching.js.org](https://learngitbranching.js.org/) to understand commits, branches, and pushing to GitHub.
3. **Try modifying this project** - for example, add support for a 5-day forecast (OpenWeatherMap has a forecast endpoint), or save your search history to a file.
4. **Learn about testing** - look into `pytest` and try writing a test for the `degrees_to_compass` function in `utils.py` as a first exercise.
5. **Learn about APIs generally** - this project is a great hands-on example of calling a REST API, handling HTTP status codes, and parsing JSON responses.

You now have a fully working, real-world Python project running on your machine. Nice work!
