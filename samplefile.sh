#!/bin/bash

echo "Starting Jenkins build..."


pwd
ls -l

echo "Installing pytest..."
pip install pytest > /dev/null 2>&1


echo "Running Python tests..."
pytest tests/

echo "Build complete."
