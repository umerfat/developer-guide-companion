# Project 1 — DevKit: A Developer Productivity Toolkit

**Book Reference:** Module 7 — Mini Project #1: Combine Your Skills

---

## What This Project Is

DevKit is a small developer productivity toolkit built to practise connecting multiple skills together in one coherent workflow.

It is intentionally simple. The goal is not to build a polished product — it is to experience how Python, shell scripting, file handling, logging, and Git work together in a single project.

---

## Project Structure

```
project-1-devkit/
├── main.py            # Entry point — runs all utilities in sequence
├── tools.py           # Utility functions (clean, count, palindrome, etc.)
├── setup_devkit.sh    # Shell script to automate project setup
├── notes.txt          # Simple project notes file
└── logs/
    └── usage.log      # Generated automatically when main.py runs
```

---

## Skills Practised

| Skill | Where Used |
|---|---|
| Python functions | `tools.py` — each utility is a focused function |
| Importing modules | `main.py` imports from `tools.py` |
| User input | `main.py` — `input()` calls |
| File handling | `log_usage()` writes to `logs/usage.log` |
| Shell scripting | `setup_devkit.sh` automates directory and file creation |
| Git workflow | Initialise, branch, commit, merge, push |

---

## How to Run

### Step 1 — Clone or navigate to this directory

```bash
cd project-1-devkit
```

### Step 2 — Run the toolkit

```bash
python3 main.py
```

You will be prompted to:
- Enter some text (cleaned, counted, reversed, and frequency-analysed)
- Enter a word to check if it is a palindrome

A log file is created at `logs/usage.log` recording every action taken.

### Step 3 — Automate project setup (optional)

To recreate the project structure from scratch using the shell script:

```bash
chmod +x setup_devkit.sh
./setup_devkit.sh
```

---

## Example Output

```
========================================
  Welcome to DevKit Tools!
========================================

Enter some text: Hello Developer

Cleaned text  : hello developer
Word count    : 2
Reversed      : repoleved olleh
Char frequency: {'h': 1, 'e': 3, 'l': 3, 'o': 2, 'd': 1, 'v': 1, 'r': 1}

Enter a word to check if it is a palindrome: racecar
Is 'racecar' a palindrome? True

Original list          : ['apple', 'banana', 'apple', 'mango', 'banana', 'orange', 'mango']
Without duplicates     : ['apple', 'banana', 'mango', 'orange']

All operations complete. Check logs/usage.log for the activity log.
========================================
```

---

## What the Log File Looks Like

```
2026-04-18 10:30:01 - Program started
2026-04-18 10:30:05 - Text cleaned
2026-04-18 10:30:05 - Text analysis performed
2026-04-18 10:30:08 - Palindrome check performed
2026-04-18 10:30:08 - Duplicate removal performed
2026-04-18 10:30:08 - Program ended
```

---

## Git Workflow Used in This Project

```bash
git init
git add .
git commit -m "Initial DevKit version"

git checkout -b feature-auto-logging
# make changes
git checkout main
git merge feature-auto-logging

git remote add origin <your-repo-url>
git push -u origin main
```

---

## Reflection Questions

After completing this project, ask yourself:

- Can I explain what each function in `tools.py` does?
- Do I understand how `main.py` imports and uses those functions?
- Could I add a new utility function without breaking the rest?
- Can I explain why the shell script is useful?

If the answers are mostly yes, the project has done its job.
