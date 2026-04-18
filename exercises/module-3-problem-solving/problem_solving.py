"""
exercises/module-3-problem-solving/problem_solving.py
Module 3 — Problem Solving with Python

This file contains the coding problems introduced in Module 3,
along with full solutions and explanations.

The problems are arranged by difficulty:
  - Part A: Beginner problems
  - Part B: Medium problems

Run this file to see all solutions:
    python3 problem_solving.py

Or work through each problem individually before looking at the solution.
"""

print("=" * 50)
print("  Module 3 — Problem Solving with Python")
print("=" * 50)
print()


# =============================================================================
# PART A — BEGINNER PROBLEMS
# =============================================================================

print("--- Part A: Beginner Problems ---\n")

# -----------------------------------------------------------------------------
# Problem 1: Reverse a String
# -----------------------------------------------------------------------------
# Given a string, return it with the characters in reverse order.
# Input:  "python"
# Output: "nohtyp"

def reverse_string(text):
    """
    Approach:
    Python's slice notation [start:stop:step] allows stepping backwards.
    Using [::-1] steps through the string from end to start.
    """
    return text[::-1]

print("Problem 1 — Reverse a String")
print(f"  Input : 'python'")
print(f"  Output: '{reverse_string('python')}'")
print()


# -----------------------------------------------------------------------------
# Problem 2: Count Character Frequency
# -----------------------------------------------------------------------------
# Given a string, count how often each character appears.
# Spaces are ignored.
# Input:  "hello world"
# Output: {'h': 1, 'e': 1, 'l': 3, 'o': 2, 'w': 1, 'r': 1, 'd': 1}

def char_frequency(text):
    """
    Approach:
    A dictionary maps each character to its count.
    We loop through each character, skipping spaces,
    and increment the count using dict.get() with a default of 0.
    """
    freq = {}
    for char in text:
        if char != " ":
            freq[char] = freq.get(char, 0) + 1
    return freq

print("Problem 2 — Character Frequency")
print(f"  Input : 'hello world'")
print(f"  Output: {char_frequency('hello world')}")
print()


# -----------------------------------------------------------------------------
# Problem 3: Check Palindrome
# -----------------------------------------------------------------------------
# A palindrome reads the same forwards and backwards.
# Input:  "racecar"  → True
# Input:  "python"   → False

def is_palindrome(word):
    """
    Approach:
    Normalise the input (strip whitespace, lowercase),
    then compare the string with its own reverse.
    """
    word = word.strip().lower()
    return word == word[::-1]

print("Problem 3 — Check Palindrome")
print(f"  'racecar' → {is_palindrome('racecar')}")
print(f"  'python'  → {is_palindrome('python')}")
print(f"  'Madam'   → {is_palindrome('Madam')}")
print()


# -----------------------------------------------------------------------------
# Problem 4: Remove Duplicates from a List
# -----------------------------------------------------------------------------
# Return a new list with duplicates removed, preserving original order.
# Input:  ["apple", "banana", "apple", "mango", "banana"]
# Output: ["apple", "banana", "mango"]

def remove_duplicates(lst):
    """
    Approach:
    A set tracks which items have been seen.
    We only add an item to the result list the first time we encounter it.
    This preserves insertion order, which sorting would not.
    """
    result = []
    seen = set()
    for item in lst:
        if item not in seen:
            seen.add(item)
            result.append(item)
    return result

print("Problem 4 — Remove Duplicates")
sample = ["apple", "banana", "apple", "mango", "banana"]
print(f"  Input : {sample}")
print(f"  Output: {remove_duplicates(sample)}")
print()


# =============================================================================
# PART B — MEDIUM PROBLEMS
# =============================================================================

print("--- Part B: Medium Problems ---\n")


# -----------------------------------------------------------------------------
# Problem 5: Group Student Scores
# -----------------------------------------------------------------------------
# Given a list of scores, group them into:
#   low  → 0–50
#   mid  → 51–75
#   high → 76–100

def group_scores(scores):
    """
    Approach:
    A dictionary of lists is the right structure —
    it maps each category name to a list of scores.
    We iterate once through the scores and append each
    to the appropriate group based on its value.
    """
    groups = {"low": [], "mid": [], "high": []}
    for score in scores:
        if score <= 50:
            groups["low"].append(score)
        elif score <= 75:
            groups["mid"].append(score)
        else:
            groups["high"].append(score)
    return groups

print("Problem 5 — Group Student Scores")
scores = [33, 67, 89, 45, 76, 59, 12, 95]
print(f"  Input : {scores}")
print(f"  Output: {group_scores(scores)}")
print()


# -----------------------------------------------------------------------------
# Problem 6: Find the Most Frequent Word
# -----------------------------------------------------------------------------
# Given a sentence, find the word that appears most often.
# If there is a tie, return any one of the tied words.
# Input:  "the cat sat on the mat the cat"
# Output: "the"

def most_frequent_word(sentence):
    """
    Approach:
    1. Normalise and split the sentence into words.
    2. Use a dictionary to count occurrences of each word.
    3. Find the word with the highest count.

    We track the current best word and count as we go,
    avoiding a second pass through the dictionary.
    """
    words = sentence.lower().split()
    counts = {}
    for word in words:
        counts[word] = counts.get(word, 0) + 1

    best_word = None
    best_count = 0
    for word, count in counts.items():
        if count > best_count:
            best_word = word
            best_count = count

    return best_word

print("Problem 6 — Most Frequent Word")
sentence = "the cat sat on the mat the cat"
print(f"  Input : '{sentence}'")
print(f"  Output: '{most_frequent_word(sentence)}'")
print()


# -----------------------------------------------------------------------------
# Problem 7: Check for Unique Characters
# -----------------------------------------------------------------------------
# Given a string, return True if all characters are unique (no duplicates).
# Input:  "python"  → True
# Input:  "hello"   → False

def all_unique(text):
    """
    Approach:
    A set automatically discards duplicates.
    If the set length equals the string length,
    every character appeared exactly once.
    """
    return len(set(text)) == len(text)

print("Problem 7 — All Unique Characters")
print(f"  'python' → {all_unique('python')}")
print(f"  'hello'  → {all_unique('hello')}")
print()


# -----------------------------------------------------------------------------
# Problem 8: FizzBuzz
# -----------------------------------------------------------------------------
# For numbers 1 to n:
#   - Print "Fizz" if divisible by 3
#   - Print "Buzz" if divisible by 5
#   - Print "FizzBuzz" if divisible by both
#   - Otherwise print the number

def fizzbuzz(n):
    """
    Approach:
    Check divisibility by 15 (both 3 and 5) first.
    If we check 3 and 5 separately without this,
    we would print "Fizz" and miss "FizzBuzz".
    """
    results = []
    for i in range(1, n + 1):
        if i % 15 == 0:
            results.append("FizzBuzz")
        elif i % 3 == 0:
            results.append("Fizz")
        elif i % 5 == 0:
            results.append("Buzz")
        else:
            results.append(str(i))
    return results

print("Problem 8 — FizzBuzz (1 to 20)")
print(f"  {' '.join(fizzbuzz(20))}")
print()


# =============================================================================
# PRACTICE CHALLENGES
# =============================================================================
print("--- Your Turn: Practice Challenges ---\n")

challenges = [
    "1. Write a function that takes a list of numbers and returns only the even ones.",
    "2. Write a function that counts how many vowels are in a string.",
    "3. Given two lists, return a list of elements they have in common.",
    "4. Write a function that returns the second-largest number in a list.",
    "5. Given a sentence, return a dictionary of word lengths (word → length).",
]

for challenge in challenges:
    print(f"  {challenge}")
