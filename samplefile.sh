#!/bin/bash

echo "Starting Jenkins build..."

# Show current folder and files
pwd
ls -l

# Install pytest
echo "Installing pytest..."
pip install pytest > /dev/null 2>&1

# Run the test
echo "Running Python tests..."
pytest tests/

echo "Build complete."
