# Dockerfile — Hello Cloud
# Module 9 | Mini Project #2: Deploy to the Cloud
#
# This Dockerfile packages the Flask application into a container.
# It is included as a reference from Module 8 (Containers section).
# You do not need to use Docker to complete Module 9 — EC2 deployment
# uses Python directly. This file is provided for learning purposes.
#
# How to build and run (if Docker is installed):
#   docker build -t hello-cloud .
#   docker run -p 5000:5000 hello-cloud
#   Then open: http://localhost:5000

# Use an official Python base image
FROM python:3.10-slim

# Set the working directory inside the container
WORKDIR /app

# Copy and install dependencies first (improves layer caching)
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copy the rest of the application code
COPY . .

# Run the application
CMD ["python", "app.py"]
