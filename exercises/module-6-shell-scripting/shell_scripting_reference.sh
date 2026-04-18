#!/bin/bash
# exercises/module-6-shell-scripting/shell_scripting_reference.sh
# Module 6 — Shell Scripting for Automation
#
# This file covers the core shell scripting concepts from Module 6,
# with examples for each concept and a set of practice exercises.
#
# Read through each section and try the examples in your own terminal.

# =============================================================================
# 1. YOUR FIRST SCRIPT
# =============================================================================

# Every script starts with a shebang line that tells the OS which shell to use.
# #!/bin/bash

# Save the following to a file called hello.sh and run it:
#
#   #!/bin/bash
#   echo "Hello, Developer!"
#   echo "Today is: $(date)"
#
# Make it executable and run:
#   chmod +x hello.sh
#   ./hello.sh


# =============================================================================
# 2. VARIABLES
# =============================================================================

# Assign a value — NO spaces around the = sign
name="Umer"
course="DevOps"

# Use a variable with $
echo "Student: $name"
echo "Course : $course"

# Store command output in a variable
today=$(date)
echo "Today  : $today"

# Arithmetic
x=10
y=3
result=$((x + y))
echo "10 + 3 = $result"


# =============================================================================
# 3. USER INPUT
# =============================================================================

# read waits for the user to type something and stores it in a variable
echo "What is your name?"
read student_name
echo "Hello, $student_name!"

# Read with a prompt on the same line
read -p "Enter your age: " student_age
echo "You are $student_age years old."


# =============================================================================
# 4. CONDITIONALS
# =============================================================================

# Basic if / elif / else
score=78

if [ "$score" -ge 90 ]; then
    echo "Grade: A"
elif [ "$score" -ge 75 ]; then
    echo "Grade: B"
elif [ "$score" -ge 60 ]; then
    echo "Grade: C"
else
    echo "Grade: Below passing"
fi

# Check if a file exists
if [ -f "notes.txt" ]; then
    echo "notes.txt exists"
else
    echo "notes.txt does not exist"
fi

# Check if a directory exists
if [ -d "logs" ]; then
    echo "logs/ directory exists"
else
    mkdir logs
    echo "logs/ directory created"
fi

# Common test operators:
# -f file     → true if file exists and is a regular file
# -d dir      → true if directory exists
# -z string   → true if string is empty
# -n string   → true if string is not empty
# -eq         → numbers equal
# -ne         → numbers not equal
# -gt         → greater than
# -lt         → less than
# -ge         → greater than or equal
# -le         → less than or equal


# =============================================================================
# 5. LOOPS
# =============================================================================

# for loop over a list
for fruit in apple banana mango orange
do
    echo "  - $fruit"
done

# for loop over files
for file in *.txt
do
    echo "Found file: $file"
done

# for loop with a numeric range
for i in {1..5}
do
    echo "Count: $i"
done

# while loop
count=1
while [ $count -le 5 ]
do
    echo "While count: $count"
    count=$((count + 1))
done


# =============================================================================
# 6. FUNCTIONS
# =============================================================================

# Define a function
greet() {
    echo "Hello, $1!"          # $1 is the first argument passed to the function
}

log_message() {
    echo "$(date): $1" >> "script.log"
}

# Call the functions
greet "Umer"
greet "Developer"
log_message "Script started"


# =============================================================================
# 7. COMMON COMMANDS USED IN SCRIPTS
# =============================================================================

# echo — print text
echo "Hello"

# Append text to a file (>> appends, > overwrites)
echo "New line" >> output.txt

# Create a directory (mkdir -p avoids error if it already exists)
mkdir -p project/logs

# Copy a file
cp source.txt destination.txt

# Move or rename
mv old-name.txt new-name.txt

# Check exit status of last command (0 = success, non-zero = failure)
ls /nonexistent 2>/dev/null
echo "Exit code: $?"

# Stop the script on first error
set -e


# =============================================================================
# 8. CRON JOBS — SCHEDULING SCRIPTS
# =============================================================================

# cron runs commands on a schedule.
# Edit your crontab with: crontab -e
#
# Format: minute  hour  day  month  weekday  command
#
# Examples:
#   Run every day at 2am:
#   0 2 * * * /home/user/backup.sh
#
#   Run every Monday at 9am:
#   0 9 * * 1 /home/user/weekly-report.sh
#
#   Run every 15 minutes:
#   */15 * * * * /home/user/check-status.sh


# =============================================================================
# PRACTICE EXERCISES
# =============================================================================
# Write these scripts in separate .sh files and run them in your terminal.

echo ""
echo "=== Practice Exercises ==="
echo ""

exercises=(
    "1. Write a script that asks for your name and prints a personalised greeting."
    "2. Write a script with a for loop that prints the numbers 1 to 10, one per line."
    "3. Write a script that checks if a file named config.txt exists; create it if not."
    "4. Write a script that loops through all .sh files in the current directory and prints each filename."
    "5. Add a logging function to any script you have written that records actions to a .log file."
    "6. Extend automate.sh from Project 3 to also back up .py files in addition to .txt files."
)

for exercise in "${exercises[@]}"
do
    echo "  $exercise"
done
