# Dockerfile for Landing Page Project
# Serves the static landing page using Python's built-in HTTP server

FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy project files
COPY index.html .
COPY server.py .

# Expose port 3000
EXPOSE 3000

# Run the server
CMD ["python", "server.py"]

# Build: docker build -t landing-page .
# Run: docker run -p 3000:3000 landing-page
# Test: curl http://localhost:3000
