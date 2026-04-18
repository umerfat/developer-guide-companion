#!/bin/bash
# exercises/module-5-git/git_workflow_reference.sh
# Module 5 — Git & GitHub: Version Control Made Simple
#
# This script is a REFERENCE FILE — not meant to be run all at once.
# Each section shows Git commands introduced in Module 5 with explanations.
#
# The Mini Project at the bottom is a step-by-step workflow you can follow
# in your own terminal to practise a complete Git cycle.

# =============================================================================
# 1. INITIAL SETUP (run once per machine)
# =============================================================================

# Tell Git who you are — used in commit history
git config --global user.name "Your Name"
git config --global user.email "you@example.com"

# Verify your settings
git config --list


# =============================================================================
# 2. STARTING A REPOSITORY
# =============================================================================

# Create a new project folder and initialise Git
mkdir my-project
cd my-project
git init
# Git now tracks this directory. A hidden .git/ folder is created.

# Or clone an existing repository from GitHub
git clone https://github.com/username/repository-name.git


# =============================================================================
# 3. THE BASIC WORKFLOW: STAGE → COMMIT → PUSH
# =============================================================================

# Check what has changed (always safe to run — it changes nothing)
git status

# Stage a specific file for the next commit
git add app.py

# Stage all changed files at once
git add .

# Commit the staged changes with a descriptive message
git commit -m "Add initial Flask application"

# Push the commit to GitHub (first time)
git push -u origin main

# Push on subsequent times (after -u is set)
git push


# =============================================================================
# 4. VIEWING HISTORY
# =============================================================================

# Show the full commit log
git log

# Show a compact one-line version of the log
git log --oneline

# Show what changed in a specific commit (use the commit hash from log)
git show abc1234


# =============================================================================
# 5. BRANCHING
# =============================================================================

# List all local branches (* marks the current branch)
git branch

# Create a new branch
git branch feature-login

# Switch to an existing branch
git checkout feature-login

# Create a new branch AND switch to it in one step
git checkout -b feature-signup

# Merge a branch back into main
git checkout main
git merge feature-login

# Delete a branch after merging
git branch -d feature-login


# =============================================================================
# 6. CONNECTING TO GITHUB
# =============================================================================

# Link your local repo to a GitHub repository
git remote add origin https://github.com/username/my-project.git

# Verify the remote URL is correct
git remote -v

# Push and set upstream tracking
git push -u origin main

# Pull the latest changes from GitHub
git pull


# =============================================================================
# 7. COMMON FIXES (Safe Operations)
# =============================================================================

# Undo changes to a file before staging (restores the last committed version)
git checkout -- app.py

# Unstage a file (remove from staging area without losing changes)
git reset HEAD app.py

# If you committed but forgot to include a file
git add forgotten-file.py
git commit --amend
# Note: avoid --amend on commits already pushed to GitHub

# View what changed between working directory and last commit
git diff

# View what is staged and ready to commit
git diff --cached


# =============================================================================
# 8. .gitignore — TELLING GIT WHAT TO IGNORE
# =============================================================================

# Create a .gitignore file to exclude files from version control.
# Common things to ignore:

cat > .gitignore << 'EOF'
# Python
__pycache__/
*.pyc
*.pyo
.env
venv/

# Logs
logs/
*.log

# OS files
.DS_Store
Thumbs.db

# SSH keys and secrets
*.pem
*.key
.env
EOF


# =============================================================================
# MINI PROJECT — YOUR FIRST FULL GIT WORKFLOW
# =============================================================================
# Follow these steps in your terminal to practise a complete Git cycle.
# This matches the Mini Project in Module 5.

# Step 1: Create a project and initialise Git
mkdir git-practice
cd git-practice
git init

# Step 2: Create and commit a file
echo "print('Hello Developer')" > app.py
git add app.py
git commit -m "Initial commit: add app.py"

# Step 3: Create a feature branch and make a change
git checkout -b feature-update-message
echo "print('Welcome to Git workflow practice')" > app.py
git add app.py
git commit -m "Update welcome message on feature branch"

# Step 4: Merge the feature branch back to main
git checkout main
git merge feature-update-message

# Step 5: Push to GitHub
# (Create an empty repository on GitHub first, then:)
# git remote add origin https://github.com/your-username/git-practice.git
# git push -u origin main

echo "Git workflow practice complete."
echo "Check 'git log --oneline' to see your commit history."


# =============================================================================
# PRACTICE EXERCISES
# =============================================================================
# Try these in your terminal:
#
# 1. Initialise a new repo, create three files, and make a separate commit for each.
# 2. Create a branch called feature-about, add a file, merge it back to main.
# 3. Add a .gitignore that excludes *.log and __pycache__/.
# 4. Use 'git log --oneline' after each commit to watch the history grow.
# 5. Push your practice repo to GitHub and confirm it appears there.
