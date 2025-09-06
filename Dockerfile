# Use an official Python runtime as the base image
FROM python:3.10-slim

# Set the working directory
WORKDIR /app

# Copy the current directory contents into the container at /app
COPY . /app

# Install pip (if necessary) and update it
RUN pip install --upgrade pip

# Install dependencies, including dev dependencies for testing
RUN pip install -e ".[dev]"

# Install additional dependencies explicitly (if needed)
RUN pip install pytest freezegun validators

# Command to run the test.sh script
CMD ["bash", "./test.sh"]
