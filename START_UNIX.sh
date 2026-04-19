#!/bin/bash

# PlayVault Quick Start Script for macOS/Linux

echo ""
echo "================================"
echo " PlayVault - Quick Start"
echo "================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js is not installed!"
    echo "Please download and install Node.js from: https://nodejs.org/"
    echo ""
    exit 1
fi

echo "✓ Node.js detected"
node --version
echo ""

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "ERROR: npm is not installed!"
    exit 1
fi

echo "✓ npm detected"
npm --version
echo ""

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to install dependencies"
        exit 1
    fi
    echo "✓ Dependencies installed"
    echo ""
fi

# Start the server
echo "Starting PlayVault..."
echo ""
echo "🎮 Server will start in a moment..."
echo "📍 Home: http://localhost:5000"
echo "📊 Admin: http://localhost:5000/admin.html"
echo "👤 Login: admin / password123"
echo ""
sleep 2

npm start
