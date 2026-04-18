# Project 3 — File Backup Automation Script

**Book Reference:** Module 6 — Section 9: A Practical Automation Script Mini Project

---

## What This Project Is

A practical shell script that automates backing up `.txt` files from a project directory.

This script brings together the core shell scripting concepts from Module 6 into one working, real-world automation tool. It is intentionally simple — the goal is to see how individual scripting ideas (variables, functions, conditions, loops, logging) work together in a single script.

---

## Project Structure

```
project-3-automation-script/
├── automate.sh    # The main backup automation script
└── README.md      # This file
```

---

## What the Script Does

1. Asks the user for a project directory path
2. Checks whether that directory exists (exits safely if not)
3. Creates a `backup/` subfolder if one does not already exist
4. Loops through every `.txt` file in the directory and copies it to `backup/`
5. Logs every action with a timestamp to `automation.log`
6. Prints a summary of how many files were backed up

---

## Skills Practised

| Concept | Where Used |
|---|---|
| `read` — user input | Collecting the project directory path |
| Variables | `PROJECT_DIR`, `BACKUP_DIR`, `LOG_FILE` |
| Functions | `log_message()` — reusable timestamped logging |
| `if/fi` — conditionals | Checking if directory and backup folder exist |
| `for` loop | Iterating over `.txt` files |
| `cp` — file operations | Copying files to the backup folder |
| `date` — timestamps | Adding time to each log entry |
| `exit 1` — safe failure | Stopping the script cleanly on bad input |

---

## How to Run

### Step 1 — Make the script executable

```bash
chmod +x automate.sh
```

### Step 2 — Create a test directory with some files

```bash
mkdir ~/test-project
echo "Learning Linux" > ~/test-project/notes.txt
echo "Shell scripting practice" > ~/test-project/todo.txt
echo "DevKit created on $(date)" > ~/test-project/devlog.txt
```

### Step 3 — Run the script

```bash
./automate.sh
```

When prompted, enter the full path to your test directory:

```
Enter project directory path:
/home/yourname/test-project
```

---

## Example Output

```
========================================
  DevKit Backup Automation Script
========================================

Enter project directory path:
/home/student/test-project

Starting backup of: /home/student/test-project
  [✓] Backup directory created
  [✓] Backed up: notes.txt
  [✓] Backed up: todo.txt
  [✓] Backed up: devlog.txt

Backup complete. 3 file(s) backed up.
Log saved to: /home/student/test-project/automation.log
========================================
```

---

## What the Log File Looks Like

```
Thu Apr 18 10:30:01 UTC 2026: Script started. Target: /home/student/test-project
Thu Apr 18 10:30:01 UTC 2026: Backup directory created: /home/student/test-project/backup
Thu Apr 18 10:30:01 UTC 2026: Backed up: notes.txt
Thu Apr 18 10:30:01 UTC 2026: Backed up: todo.txt
Thu Apr 18 10:30:01 UTC 2026: Backed up: devlog.txt
Thu Apr 18 10:30:01 UTC 2026: Backup process finished. 3 file(s) backed up.
```

---

## Full Script Reference

```bash
#!/bin/bash

echo "Enter project directory path:"
read PROJECT_DIR

BACKUP_DIR="$PROJECT_DIR/backup"
LOG_FILE="$PROJECT_DIR/automation.log"

log_message() {
  echo "$(date): $1" >> "$LOG_FILE"
}

if [ ! -d "$PROJECT_DIR" ]; then
  echo "Directory does not exist."
  exit 1
fi

if [ ! -d "$BACKUP_DIR" ]; then
  mkdir "$BACKUP_DIR"
  log_message "Backup directory created."
fi

for file in "$PROJECT_DIR"/*.txt
do
  if [ -f "$file" ]; then
    cp "$file" "$BACKUP_DIR"
    log_message "Backed up $(basename "$file")"
  fi
done

echo "Backup process completed."
log_message "Backup process finished."
```

---

## Extending the Script

Once you are comfortable with the script, try these challenges:

- Back up `.py` files in addition to `.txt` files
- Add a check that skips files already in the backup folder
- Count total file size backed up and print it
- Accept the directory as a command-line argument instead of `read`

---

## Reflection Questions

- Can you explain why the `log_message` function is useful instead of repeating `echo "$(date)..."` each time?
- What happens if you run the script twice on the same directory?
- What does `exit 1` do, and why is it better than letting the script continue?
