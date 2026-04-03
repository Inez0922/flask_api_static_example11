# Use a lightweight official Python 3.11 image
FROM python:3.11-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the dependency list into the container
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the Flask application code into the container
COPY app.py .

# Copy static files into the container
COPY static ./static

# Expose port 8080
EXPOSE 8080

# Command to run the Flask app
CMD ["python", "app.py"]