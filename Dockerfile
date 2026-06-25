# Use an official Python runtime as a parent image
FROM python:3.13-slim

# Set the working directory in the container
WORKDIR /app

# Copy requirements first for better Docker layer caching
COPY requirements.txt .

# Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the current directory contents into the container at /app
COPY . .

# Make port 3000 available to the world outside this container
EXPOSE 3000

# Create a non-root user for security
RUN useradd --create-home --shell /bin/bash app_user
USER app_user

# Run Streamlit when the container launches
CMD ["streamlit", "run", "app.py", "--server.port=3000", "--server.address=0.0.0.0"]
