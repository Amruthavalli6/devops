#!/bin/bash

echo "Starting Jenkins build..."
pwd
ls -l

echo "Running Python tests with unittest..."
python3 -m unittest discover -s tests

echo "Build complete."



