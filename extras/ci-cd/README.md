# Extras — CI/CD Pipeline Reference

**Book Reference:** Module 8 — Intro to DevOps & Cloud Basics, Section 4.1

---

## What This Is

The `ci.yml` file in this directory is the GitHub Actions CI pipeline introduced in Module 8.

It is provided here as a working reference so you can see the full file and understand its structure.

---

## What It Does

Every time code is pushed to the repository, GitHub automatically:

1. Checks out the code
2. Sets up a Python 3.10 environment
3. Installs dependencies from `requirements.txt`
4. Runs all tests with `pytest`

If any step fails, GitHub reports the failure immediately — before bad code reaches other teammates or a server.

---

## How to Use It in Your Own Repository

1. Create the directory structure in your project root:
   ```bash
   mkdir -p .github/workflows
   ```

2. Copy `ci.yml` into it:
   ```bash
   cp extras/ci-cd/ci.yml .github/workflows/ci.yml
   ```

3. Add a `requirements.txt` with at least `pytest` listed:
   ```
   flask
   pytest
   ```

4. Add a basic test file (example):
   ```python
   # test_app.py
   def test_example():
       assert 1 + 1 == 2
   ```

5. Commit and push:
   ```bash
   git add .
   git commit -m "Add CI pipeline"
   git push
   ```

6. On GitHub, go to **Actions** tab — you will see the pipeline running.

---

## Key Concept

CI/CD is less about speed and more about repeatability.

- Every push runs the same steps
- Failures are caught early, not during deployment
- The process is identical regardless of who pushes
