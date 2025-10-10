#!/bin/bash

set -e  
set -x 

echo "Starting Jenkins build..."

pwd
ls -l

echo "Installing pytest..."
if ! pip install pytest > /dev/null 2>&1; then
    echo "Failed to install pytest."
    exit 1
fi

echo "Running Python tests..."
if ! pytest tests/; then
    echo "Tests failed."
    exit 1
fi

echo "Build complete."
