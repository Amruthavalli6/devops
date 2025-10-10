#!/bin/bash
set -e
set -x

echo "Starting Jenkins build..."

pwd
ls -l

echo "Checking Python and pip versions..."
python3 --version
pip3 --version || echo "pip3 not found"

echo "Creating virtual environment..."
python3 -m venv venv

echo "Activating virtual environment..."
source venv/bin/activate

echo "Upgrading pip inside virtual environment..."
pip install --upgrade pip

echo "Installing pytest inside virtual environment..."
pip install pytest

echo "Running Python tests..."
pytest tests/

echo "Build complete."


