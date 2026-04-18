#!/bin/bash
# automate.sh — File Backup Automation Script
# Module 6 | Section 9: A Practical Automation Script Mini Project
#
# This script:
#   - Accepts a project directory path from the user
#   - Checks whether that directory exists
#   - Creates a backup folder if one does not exist
#   - Loops through .txt files and backs them up
#   - Records all actions in a timestamped log file
#
# Usage:
#   chmod +x automate.sh
#   ./automate.sh
#
# Skills practised:
#   - User input with read
#   - Variables and functions
#   - Conditional checks (if/fi)
#   - Loops (for)
#   - File operations (cp, mkdir)
#   - Logging with timestamps

# --- Step 2: Script Header ---
# The shebang above (#!/bin/bash) tells the system to use Bash.

# --- Step 3: Read User Input ---
echo "========================================"
echo "  DevKit Backup Automation Script"
echo "========================================"
echo ""
echo "Enter project directory path:"
read PROJECT_DIR

# --- Step 4: Define Variables ---
BACKUP_DIR="$PROJECT_DIR/backup"
LOG_FILE="$PROJECT_DIR/automation.log"

# --- Step 5: Define a Logging Function ---
# This function accepts a message and writes a timestamped line to the log file.
# Using a function avoids repeating the same echo + redirect logic throughout the script.
log_message() {
  echo "$(date): $1" >> "$LOG_FILE"
}

# --- Step 6: Check If the Directory Exists ---
# If the directory does not exist, there is nothing to back up.
# The script exits early and safely rather than continuing blindly.
if [ ! -d "$PROJECT_DIR" ]; then
  echo ""
  echo "Error: Directory '$PROJECT_DIR' does not exist."
  echo "Please provide a valid path and try again."
  exit 1
fi

log_message "Script started. Target: $PROJECT_DIR"
echo ""
echo "Starting backup of: $PROJECT_DIR"

# --- Step 7: Ensure the Backup Folder Exists ---
# The -d test checks if the directory already exists.
# If not, it is created. This allows the script to run multiple times safely.
if [ ! -d "$BACKUP_DIR" ]; then
  mkdir "$BACKUP_DIR"
  log_message "Backup directory created: $BACKUP_DIR"
  echo "  [✓] Backup directory created"
else
  log_message "Backup directory already exists: $BACKUP_DIR"
  echo "  [✓] Backup directory already exists"
fi

# --- Step 8: Loop Through Files and Back Them Up ---
# The loop iterates over every .txt file in the project directory.
# -f checks that the item is a regular file (not a directory).
count=0
for file in "$PROJECT_DIR"/*.txt
do
  if [ -f "$file" ]; then
    cp "$file" "$BACKUP_DIR"
    log_message "Backed up: $(basename "$file")"
    echo "  [✓] Backed up: $(basename "$file")"
    count=$((count + 1))
  fi
done

if [ "$count" -eq 0 ]; then
  echo "  [!] No .txt files found in $PROJECT_DIR"
  log_message "No .txt files found to back up."
fi

# --- Step 9: Completion Message ---
echo ""
echo "Backup complete. $count file(s) backed up."
echo "Log saved to: $LOG_FILE"
log_message "Backup process finished. $count file(s) backed up."
echo "========================================"
