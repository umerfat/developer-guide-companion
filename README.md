# Developer Guide for Beginners — Companion Repository

**Companion repository for the book:**
*Developer Guide for Beginners: From Zero to Real-World Skills, Projects, and Your First Internship*
by Umer Hurrah

---

## What This Repository Is

This repository contains all the hands-on project code, exercises, and reference scripts that accompany the book.

Every file here maps directly to a module in the book. Nothing is here for decoration — each file is something you build, run, or study as part of your learning.

---

## Repository Structure

```
developer-guide-companion/
│
├── project-1-devkit/               ← Module 7: Mini Project #1
│   ├── main.py                     Entry point — runs all utilities
│   ├── tools.py                    Utility functions library
│   ├── setup_devkit.sh             Automates project setup
│   ├── notes.txt                   Project notes file
│   └── logs/                       Generated log output directory
│
├── project-2-hello-cloud/          ← Module 9: Mini Project #2
│   ├── app.py                      Flask web application
│   ├── requirements.txt            Python dependencies
│   ├── Dockerfile                  Container reference (Module 8)
│   └── README.md
│
├── project-3-automation-script/    ← Module 6: Shell Scripting Mini Project
│   ├── automate.sh                 File backup automation script
│   └── README.md
│
├── exercises/
│   ├── module-2-python-basics/
│   │   └── python_basics.py        Variables, loops, functions, lists, dicts
│   ├── module-3-problem-solving/
│   │   └── problem_solving.py      8 coding problems with full solutions
│   ├── module-4-linux/
│   │   └── linux_commands_reference.sh   Linux command reference with comments
│   ├── module-5-git/
│   │   └── git_workflow_reference.sh     Git commands and full workflow
│   └── module-6-shell-scripting/
│       └── shell_scripting_reference.sh  Shell scripting concepts and exercises
│
├── extras/
│   └── ci-cd/
│       ├── ci.yml                  GitHub Actions pipeline (Module 8)
│       └── README.md
│
├── .gitignore
└── README.md                       ← You are here
```

---

## Projects at a Glance

### Project 1 — DevKit (Module 7)

A small developer productivity toolkit that brings together Python, shell scripting, file handling, logging, and Git into one coherent project.

| Component | What it does |
|---|---|
| `tools.py` | Utility functions: clean text, count words, check palindromes, remove duplicates |
| `main.py` | Entry point that imports and runs all utilities |
| `setup_devkit.sh` | Shell script that automates the entire project setup |
| `logs/usage.log` | Generated at runtime — records every action taken |

**Run it:**
```bash
cd project-1-devkit
python3 main.py
```

---

### Project 2 — Hello Cloud (Module 9)

A minimal Flask web application deployed to an AWS EC2 instance. The project demonstrates the complete flow:

```
Local code → GitHub → EC2 → Running application → Browser
```

| Component | What it does |
|---|---|
| `app.py` | Flask app with three routes: `/`, `/health`, `/about` |
| `requirements.txt` | Lists Flask as a dependency |
| `Dockerfile` | Container reference from Module 8 |

**Run locally:**
```bash
cd project-2-hello-cloud
pip install flask
python3 app.py
# Open: http://localhost:5000
```

**Deploy to EC2:** See `project-2-hello-cloud/README.md` for the full 8-step deployment guide.

---

### Project 3 — Automation Script (Module 6)

A shell script that backs up `.txt` files from a directory and logs every action with timestamps. Demonstrates user input, conditionals, loops, functions, and file operations working together.

**Run it:**
```bash
cd project-3-automation-script
chmod +x automate.sh
./automate.sh
```

---

## Exercises by Module

| Module | File | What it covers |
|---|---|---|
| Module 2 | `exercises/module-2-python-basics/python_basics.py` | Variables, data types, input, conditionals, loops, functions, lists, dicts, strings |
| Module 3 | `exercises/module-3-problem-solving/problem_solving.py` | 8 coding problems with solutions and explanations |
| Module 4 | `exercises/module-4-linux/linux_commands_reference.sh` | Navigation, file management, permissions, processes, installing software |
| Module 5 | `exercises/module-5-git/git_workflow_reference.sh` | Git setup, staging, commits, branching, merging, pushing to GitHub |
| Module 6 | `exercises/module-6-shell-scripting/shell_scripting_reference.sh` | Variables, input, conditionals, loops, functions, cron |

---

## How to Use This Repository

### Option A — Follow the book

Work through the book module by module. When a module references a project or exercise, open the corresponding folder here and follow along.

### Option B — Explore directly

Open any file, read the comments at the top, and run it. Every file is self-contained and explains what it does.

### Option C — Use as a reference

Come back to this repository as you continue learning. The exercises and commands here serve as a reference you can return to when you need a reminder of syntax or workflow.

---

## Getting Started

### Prerequisites

- Python 3.8 or higher
- Git
- A terminal (Mac/Linux) or Git Bash (Windows)
- VS Code (recommended editor)

### Clone this repository

```bash
git clone https://github.com/<your-username>/developer-guide-companion.git
cd developer-guide-companion
```

### Run the first project

```bash
cd project-1-devkit
python3 main.py
```

---

## How the Code Is Written

Every file in this repository follows these principles from the book:

- **Clarity over cleverness** — code is written to be understood, not to impress
- **One function, one job** — each function does exactly one thing
- **Comments explain why, not just what** — context is included where it matters
- **Beginner-safe** — no advanced patterns are introduced without explanation

---

## Module Map

| Module | Topic | Project / Exercise |
|---|---|---|
| 1 | Developer Mindset & Roadmap | — |
| 2 | Python Basics | `exercises/module-2-python-basics/` |
| 3 | Problem Solving with Python | `exercises/module-3-problem-solving/` |
| 4 | Linux Fundamentals | `exercises/module-4-linux/` |
| 5 | Git & GitHub | `exercises/module-5-git/` |
| 6 | Shell Scripting | `exercises/module-6-shell-scripting/` + `project-3-automation-script/` |
| 7 | Mini Project #1 | `project-1-devkit/` |
| 8 | DevOps & Cloud Basics | `extras/ci-cd/` |
| 9 | Mini Project #2 | `project-2-hello-cloud/` |
| 10 | AI & Modern Intelligent Systems | — (conceptual module) |
| 11 | Career Launchpad | — (guidance module) |

---

## About the Book

*Developer Guide for Beginners* is written for college students, fresh graduates, and self-learners who want practical software development skills, real projects, and a clear path toward internships and entry-level roles.

The book covers Python, Linux, Git, shell scripting, DevOps basics, cloud deployment, AI fundamentals, and career preparation — in a single guided learning path.

**Author:** Umer Hurrah
**Edition:** First Edition (2026)

---

## Licence

This repository is shared for educational purposes to accompany the book.
Please do not redistribute the code as your own work.
