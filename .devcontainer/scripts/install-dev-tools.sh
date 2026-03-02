#!/usr/bin/env bash
# Run this command from the PyTorch directory after cloning the source code using the “Get the PyTorch Source“ section below
# Create Python virtual environment
python3 -m venv /opt/venv
export PATH="/opt/venv/bin:$PATH"
pip install --upgrade pip
pip install -r requirements.txt
git submodule sync
git submodule update --init --recursive

# This takes some time
make setup-lint
