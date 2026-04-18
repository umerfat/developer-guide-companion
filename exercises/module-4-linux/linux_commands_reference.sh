#!/bin/bash
# exercises/module-4-linux/linux_commands_reference.sh
# Module 4 — Linux Fundamentals: The Developer's Playground
#
# This script is a REFERENCE FILE — not meant to be run all at once.
# Each section shows commands introduced in Module 4.
# Run individual commands in your terminal to practise.
#
# Usage:
#   Read through each section.
#   Open a terminal and try the commands yourself.
#   The comments explain what each command does.

# =============================================================================
# 1. NAVIGATION
# =============================================================================

# Show your current directory (Print Working Directory)
pwd

# List files and folders in the current directory
ls

# List with detailed info (permissions, size, date)
ls -l

# List including hidden files (files starting with .)
ls -la

# Move into a directory
cd projects/

# Move up one level to the parent directory
cd ..

# Go directly to your home directory
cd ~

# Go back to the previous directory you were in
cd -


# =============================================================================
# 2. CREATING AND MANAGING FILES AND DIRECTORIES
# =============================================================================

# Create a new directory
mkdir my-project

# Create nested directories in one command
mkdir -p my-project/src/utils

# Create an empty file
touch notes.txt

# Create multiple files at once
touch file1.txt file2.txt file3.txt

# Copy a file
cp notes.txt notes-backup.txt

# Copy a directory and its contents
cp -r my-project/ my-project-backup/

# Move or rename a file
mv notes.txt renamed-notes.txt

# Move a file into a directory
mv renamed-notes.txt my-project/

# Remove a file
rm file1.txt

# Remove a directory and its contents (use with care)
rm -r my-project-backup/


# =============================================================================
# 3. VIEWING FILE CONTENTS
# =============================================================================

# Print entire file contents to the terminal
cat notes.txt

# View a long file one screen at a time (press q to quit)
less large-file.txt

# Show the first 10 lines of a file
head notes.txt

# Show the first 20 lines
head -n 20 notes.txt

# Show the last 10 lines
tail notes.txt

# Follow a file as it grows (useful for logs — press Ctrl+C to stop)
tail -f logs/usage.log

# Count lines, words, and characters in a file
wc notes.txt

# Count only lines
wc -l notes.txt


# =============================================================================
# 4. SEARCHING
# =============================================================================

# Search for a word inside a file
grep "error" logfile.txt

# Search case-insensitively
grep -i "error" logfile.txt

# Show line numbers alongside matches
grep -n "error" logfile.txt

# Search recursively through all files in a directory
grep -r "flask" ./my-project/

# Find a file by name (starting from root — can be slow)
find / -name "app.py"

# Find in current directory only
find . -name "*.txt"

# Find files modified in the last 7 days
find . -mtime -7


# =============================================================================
# 5. PERMISSIONS
# =============================================================================

# View file permissions
ls -l

# Output example:
# -rwxr-xr-- 1 student staff 1234 Apr 18 10:00 script.sh
#
# The permission string breaks down as:
#   - (file type: - = file, d = directory)
#   rwx (owner: read, write, execute)
#   r-x (group: read, no write, execute)
#   r-- (others: read only)

# Make a file executable
chmod +x script.sh

# Set specific permissions using numbers
# 7 = rwx (read + write + execute)
# 5 = r-x (read + execute)
# 4 = r-- (read only)
chmod 755 script.sh

# Restrict a key file to owner-read only (required for SSH keys)
chmod 400 my-key.pem


# =============================================================================
# 6. PROCESSES AND SYSTEM INFO
# =============================================================================

# Show a snapshot of all running processes
ps aux

# Show a live view of CPU and memory usage (press q to quit)
top

# Show memory usage in human-readable format
free -h

# Show disk space usage
df -h

# Stop a process by its PID (get PID from ps or top)
kill 12345

# Force-kill a process
kill -9 12345

# Check network connectivity
ping google.com

# Show network configuration (Linux)
ifconfig

# Show network configuration (Windows equivalent)
# ipconfig


# =============================================================================
# 7. INSTALLING SOFTWARE
# =============================================================================

# Ubuntu / Debian — update package list
sudo apt-get update -y

# Ubuntu / Debian — install a package
sudo apt install python3 git -y

# Amazon Linux / CentOS / Red Hat — update and install
sudo yum update -y
sudo yum install python3 git -y

# macOS (Homebrew)
brew install python


# =============================================================================
# 8. MINI PROJECT — LINUX WORKSPACE
# =============================================================================
# Commands used in the Module 4 mini project:
# Building a Simple Linux Workspace

mkdir ~/linux-workspace
cd ~/linux-workspace

mkdir logs
touch todo.txt notes.txt

echo "Learn Linux" >> todo.txt
echo "Practice Linux daily" >> todo.txt

cat todo.txt
ls -l

# Edit a file in nano
# nano notes.txt

# Explore disk usage
du -sh ~/linux-workspace


# =============================================================================
# PRACTICE EXERCISES
# =============================================================================
# Try these in your terminal:
#
# 1. Create a directory called practice/ with three subdirectories inside it.
# 2. Create a file called hello.txt and add three lines of text to it using echo.
# 3. Copy hello.txt to a backup/ directory.
# 4. Search hello.txt for a specific word using grep.
# 5. Make a script file executable and run it.
# 6. Use ps aux and find the PID of the bash process.
