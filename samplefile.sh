#!/bin/bash

set -e
set -x

echo "Starting Jenkins build..."

pwd
ls -l

echo "Checking Python and pip versions..."
python3 --version
pip3 --version

echo "Installing pytest..."
if ! pip3 install pytest > /dev/null 2>&1; then
    echo "Failed to install pytest."
    exit 1
fi

echo "Running Python tests..."
if ! pytest tests/; then
    echo "Tests failed."
    exit 1
fi

echo "Build complete."
