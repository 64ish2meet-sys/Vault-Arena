@echo off
REM PlayVault Quick Start Script for Windows

echo.
echo ================================
echo  PlayVault - Quick Start
echo ================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed!
    echo Please download and install Node.js from: https://nodejs.org/
    echo.
    pause
    exit /b 1
)

echo ✓ Node.js detected
node --version
echo.

REM Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: npm is not installed!
    pause
    exit /b 1
)

echo ✓ npm detected
npm --version
echo.

REM Install dependencies if needed
if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
    if %errorlevel% neq 0 (
        echo ERROR: Failed to install dependencies
        pause
        exit /b 1
    )
    echo ✓ Dependencies installed
    echo.
)

REM Start the server
echo Starting PlayVault...
echo.
echo 🎮 Server will start in a moment...
echo 📍 Home: http://localhost:5000
echo 📊 Admin: http://localhost:5000/admin.html
echo 👤 Login: admin / password123
echo.
timeout /t 2 >nul

call npm start
pause
