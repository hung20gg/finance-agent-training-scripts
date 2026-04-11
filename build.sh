#!/usr/bin/env bash

set -e  # stop on error

ENV_NAME="verl"
PYTHON_VERSION="3.12"
BACKEND=${BACKEND:-"fsdp"} # or "megatron"

echo "Using backend: $BACKEND"

echo "========================================"
echo "Initializing Conda"
echo "========================================"

# Load conda properly
if ! command -v conda &> /dev/null; then
    echo "Conda not found. Make sure Anaconda/Miniconda is installed."
    exit 1
fi

source "$(conda info --base)/etc/profile.d/conda.sh"

echo "========================================"
echo "Creating environment (if not exists)"
echo "========================================"

if ! conda env list | grep -q "^$ENV_NAME "; then
    conda create -y -n "$ENV_NAME" python="$PYTHON_VERSION" 2>/dev/null
fi

echo "========================================"
echo "Activating environment"
echo "========================================"

conda activate $ENV_NAME

echo "Using Python:"
which python
python --version

echo "========================================"
echo "Upgrading pip"
echo "========================================"

pip install --upgrade pip setuptools wheel

echo "========================================"
echo "Cloning LlamaFactory and installing dependencies"
echo "========================================"

git clone --depth 1 https://github.com/hiyouga/LlamaFactory.git
cd LlamaFactory
pip install -e .
pip install -r requirements/metrics.txt
pip install wandb

echo "========================================"
echo "Installation Complete"
echo "========================================"

echo "To use later:"
echo "conda activate $ENV_NAME"