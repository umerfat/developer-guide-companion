#!/bin/bash
# setup_devkit.sh — DevKit Project Setup Script
# Module 7 | Mini Project #1: Combine Your Skills
#
# This script automates the creation of the DevKit project structure.
# It creates the required folders, files, and copies the Python source files.
#
# Usage:
#   chmod +x setup_devkit.sh
#   ./setup_devkit.sh
#
# Skills practised:
#   - Automating file and folder creation
#   - Grouping commands into a repeatable workflow
#   - Using shell scripts to recreate projects consistently

set -e  # Stop on first error

echo "========================================"
echo "  Setting up DevKit..."
echo "========================================"

# Create the project directory and subdirectories
mkdir -p DevKit/logs
echo "  [✓] Created DevKit/ and DevKit/logs/"

# Create the notes file with a timestamp
touch DevKit/notes.txt
echo "DevKit created on $(date)" >> DevKit/notes.txt
echo "  [✓] Created notes.txt with creation timestamp"

# Copy the Python source files into the project directory
# (Run this script from the project-1-devkit directory)
if [ -f "tools.py" ]; then
    cp tools.py DevKit/tools.py
    echo "  [✓] Copied tools.py"
else
    echo "  [!] tools.py not found — create it manually inside DevKit/"
fi

if [ -f "main.py" ]; then
    cp main.py DevKit/main.py
    echo "  [✓] Copied main.py"
else
    echo "  [!] main.py not found — create it manually inside DevKit/"
fi

echo ""
echo "Setup complete."
echo ""
echo "To run the toolkit:"
echo "  cd DevKit"
echo "  python3 main.py"
echo "========================================"
