"""
tools.py — DevKit Utility Functions
Module 7 | Mini Project #1: Combine Your Skills

This file contains small, focused utility functions used by the DevKit toolkit.
Each function does one clear thing and can be understood on its own.

Skills practised:
- Writing small, focused functions
- Working with strings, lists, and sets
- Basic file handling
- Organising logic into reusable units
"""

import datetime
import os


def clean_text(text):
    """
    Remove leading/trailing whitespace and convert text to lowercase.

    Example:
        clean_text("  Hello World  ") → "hello world"
    """
    return text.strip().lower()


def word_count(text):
    """
    Count the number of words in a string.

    Example:
        word_count("hello world") → 2
    """
    return len(text.split())


def is_palindrome(word):
    """
    Check whether a word reads the same forwards and backwards.

    Example:
        is_palindrome("racecar") → True
        is_palindrome("python")  → False
    """
    word = word.strip().lower()
    return word == word[::-1]


def remove_duplicates(lst):
    """
    Return a new list with duplicate values removed, preserving original order.

    Example:
        remove_duplicates(["apple", "banana", "apple", "mango", "banana"])
        → ["apple", "banana", "mango"]
    """
    result = []
    seen = set()
    for item in lst:
        if item not in seen:
            seen.add(item)
            result.append(item)
    return result


def log_usage(action):
    """
    Append a timestamped log entry to logs/usage.log.

    Creates the logs directory if it does not already exist.

    Example:
        log_usage("Text cleaned")
        → writes "2026-04-18 10:30:00 - Text cleaned" to logs/usage.log
    """
    os.makedirs("logs", exist_ok=True)
    with open("logs/usage.log", "a") as f:
        f.write(f"{datetime.datetime.now()} - {action}\n")


def char_frequency(text):
    """
    Return a dictionary with the frequency of each character in the text.
    Spaces are ignored.

    Example:
        char_frequency("hello") → {"h": 1, "e": 1, "l": 2, "o": 1}
    """
    freq = {}
    for char in text.replace(" ", ""):
        freq[char] = freq.get(char, 0) + 1
    return freq


def reverse_string(text):
    """
    Return the reversed version of a string.

    Example:
        reverse_string("python") → "nohtyp"
    """
    return text[::-1]
