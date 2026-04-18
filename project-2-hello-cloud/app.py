"""
app.py — Hello Cloud: Simple Flask Web Application
Module 9 | Mini Project #2: Deploy to the Cloud

This is a minimal Python web application built with Flask.
It is designed to be deployed to an AWS EC2 instance to demonstrate
a complete local → remote deployment flow.

How to run locally:
    pip install flask
    python3 app.py
    Then open: http://localhost:5000

How to run on EC2:
    python3 app.py
    Then open: http://<your-ec2-public-ip>:5000

Skills practised:
- Building a minimal web application with Flask
- Understanding routes and HTTP responses
- Deploying code to a remote cloud server
- Connecting local development to a live environment
"""

from flask import Flask

app = Flask(__name__)


@app.route("/")
def home():
    """
    Root route — returns a simple confirmation message.
    Accessible at: http://<host>:5000/
    """
    return "Your application is running."


@app.route("/health")
def health():
    """
    Health check route — useful for verifying the server is alive.
    Accessible at: http://<host>:5000/health
    """
    return "OK", 200


@app.route("/about")
def about():
    """
    About route — a simple informational page.
    Accessible at: http://<host>:5000/about
    """
    return (
        "Hello Cloud — a beginner cloud deployment project. "
        "Built as part of the Developer Guide for Beginners."
    )


if __name__ == "__main__":
    # host="0.0.0.0" makes the server accessible from outside the local machine.
    # This is required when running on EC2 so external browsers can reach it.
    app.run(host="0.0.0.0", port=5000, debug=False)
