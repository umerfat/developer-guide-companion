"""
exercises/module-2-python-basics/python_basics.py
Module 2 — Python Basics: Your First Programming Language

This file contains hands-on practice exercises covering the core Python
concepts introduced in Module 2. Work through each section in order.

Run this file with:
    python3 python_basics.py

Or copy individual sections into your terminal/editor to experiment.
"""

# =============================================================================
# 1. VARIABLES AND DATA TYPES
# =============================================================================
# Variables are containers for storing data.
# Python figures out the type automatically.

name = "Umer"           # str  — text
age = 25                # int  — whole number
height = 5.9            # float — decimal number
is_learning = True      # bool — True or False

print("=== Variables and Data Types ===")
print(f"Name      : {name}  (type: {type(name).__name__})")
print(f"Age       : {age}   (type: {type(age).__name__})")
print(f"Height    : {height} (type: {type(height).__name__})")
print(f"Learning  : {is_learning} (type: {type(is_learning).__name__})")
print()


# =============================================================================
# 2. USER INPUT
# =============================================================================
# input() pauses the program and waits for the user to type something.
# Everything returned by input() is a string.

print("=== User Input ===")
# Uncomment the lines below to try interactive input:
# user_name = input("What is your name? ")
# print(f"Hello, {user_name}!")

# For now, we use a placeholder:
user_name = "Developer"
print(f"Hello, {user_name}!")
print()


# =============================================================================
# 3. CONDITIONAL LOGIC
# =============================================================================
# if / elif / else lets the program make decisions.

print("=== Conditional Logic ===")
score = 72

if score >= 90:
    print(f"Score {score}: Grade A")
elif score >= 75:
    print(f"Score {score}: Grade B")
elif score >= 60:
    print(f"Score {score}: Grade C")
else:
    print(f"Score {score}: Below passing")
print()


# =============================================================================
# 4. LOOPS
# =============================================================================
# for loops repeat a block of code for each item in a sequence.
# while loops repeat as long as a condition is True.

print("=== Loops ===")

# for loop
fruits = ["apple", "banana", "mango"]
print("Fruits:")
for fruit in fruits:
    print(f"  - {fruit}")

# while loop
print("\nCounting to 5:")
count = 1
while count <= 5:
    print(f"  {count}")
    count += 1
print()


# =============================================================================
# 5. FUNCTIONS
# =============================================================================
# A function groups reusable logic under a name.
# define once, call as many times as needed.

print("=== Functions ===")

def greet(person_name):
    """Return a greeting string for the given name."""
    return f"Hello, {person_name}! Welcome to the developer journey."

def add(a, b):
    """Return the sum of two numbers."""
    return a + b

print(greet("Umer"))
print(f"5 + 3 = {add(5, 3)}")
print()


# =============================================================================
# 6. LISTS
# =============================================================================
# Lists store multiple items in a single variable.
# Items are ordered and accessible by index (starting at 0).

print("=== Lists ===")

languages = ["Python", "JavaScript", "Go", "Rust"]
print(f"Languages     : {languages}")
print(f"First item    : {languages[0]}")
print(f"Last item     : {languages[-1]}")
print(f"Total count   : {len(languages)}")

languages.append("TypeScript")
print(f"After append  : {languages}")

languages.remove("Go")
print(f"After remove  : {languages}")
print()


# =============================================================================
# 7. DICTIONARIES
# =============================================================================
# Dictionaries store data as key → value pairs.
# Useful for structured, labelled information.

print("=== Dictionaries ===")

student = {
    "name": "Izaan",
    "age": 20,
    "course": "Computer Science",
    "year": 2
}

print(f"Student name  : {student['name']}")
print(f"Course        : {student['course']}")

student["gpa"] = 3.8          # add a new key
print(f"After adding GPA: {student}")
print()


# =============================================================================
# 8. STRINGS
# =============================================================================
# Strings have many built-in methods for processing text.

print("=== Strings ===")

message = "hello developer"
print(f"Original      : {message}")
print(f"Uppercase     : {message.upper()}")
print(f"Capitalised   : {message.capitalize()}")
print(f"Word count    : {len(message.split())}")
print(f"Replace       : {message.replace('developer', 'world')}")
print(f"Starts with h : {message.startswith('h')}")
print(f"First char    : {message[0]}")
print(f"Last char     : {message[-1]}")
print()


# =============================================================================
# PRACTICE EXERCISES
# =============================================================================
# Try these on your own. Answers are not provided — work through them.

print("=== Practice Exercises ===")
print("Complete the following in your own file or in the terminal:\n")

exercises = [
    "1. Write a function that takes a number and returns 'even' or 'odd'.",
    "2. Create a list of 5 city names and print each one using a for loop.",
    "3. Write a function that takes two strings and returns the longer one.",
    "4. Create a dictionary for a book (title, author, year, pages).",
    "5. Write a while loop that prints the first 10 multiples of 3.",
]

for exercise in exercises:
    print(f"  {exercise}")
