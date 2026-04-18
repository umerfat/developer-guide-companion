"""
main.py — DevKit Entry Point
Module 7 | Mini Project #1: Combine Your Skills

This file is the main entry point for the DevKit toolkit.
It imports utility functions from tools.py and runs them in a clear sequence.

How to run:
    python3 main.py

Skills practised:
- Importing and reusing functions from another file
- Handling user input
- Sequencing logic clearly
- Logging program behaviour
"""

from tools import (
    clean_text,
    word_count,
    is_palindrome,
    remove_duplicates,
    log_usage,
    char_frequency,
    reverse_string,
)

print("=" * 40)
print("  Welcome to DevKit Tools!")
print("=" * 40)
print()

log_usage("Program started")

# --- Text Utilities ---
text = input("Enter some text: ")
cleaned = clean_text(text)
log_usage("Text cleaned")

print(f"\nCleaned text  : {cleaned}")
print(f"Word count    : {word_count(cleaned)}")
print(f"Reversed      : {reverse_string(cleaned)}")
print(f"Char frequency: {char_frequency(cleaned)}")
log_usage("Text analysis performed")

# --- Palindrome Check ---
print()
word = input("Enter a word to check if it is a palindrome: ")
result = is_palindrome(word)
print(f"Is '{word}' a palindrome? {result}")
log_usage("Palindrome check performed")

# --- Duplicate Removal ---
print()
sample_list = ["apple", "banana", "apple", "mango", "banana", "orange", "mango"]
print(f"Original list          : {sample_list}")
print(f"Without duplicates     : {remove_duplicates(sample_list)}")
log_usage("Duplicate removal performed")

# --- Done ---
print()
print("All operations complete. Check logs/usage.log for the activity log.")
log_usage("Program ended")
print("=" * 40)
