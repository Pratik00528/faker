#!/bin/bash

# Install dependencies with dev extras
pip install -e ".[dev]" >/dev/null

# Run tests
python -m pytest -q --disable-warnings
