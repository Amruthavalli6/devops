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
pip3 install --quiet pytest

echo "Running Python tests..."
pytest tests/

echo "Build complete."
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
pip3 install --quiet pytest

echo "Running Python tests..."
pytest tests/

echo "Build complete."

