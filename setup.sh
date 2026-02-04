#!/bin/bash

# Setup script for the landing page project
# This script sets up the environment and installs dependencies

set -e

echo "========================================="
echo "Landing Page Project Setup"
echo "========================================="

# Check if Python 3 is available
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is required but not installed."
    exit 1
fi

echo "✓ Python 3 found: $(python3 --version)"

# Create necessary directories
mkdir -p logs

echo "✓ Project structure ready"
echo ""
echo "Setup complete! Run './run_test.sh' to test or 'python3 server.py' to start the server."
