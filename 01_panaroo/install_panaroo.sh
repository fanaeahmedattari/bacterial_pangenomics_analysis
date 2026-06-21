#!/bin/bash

# ==============================================================================
# Panaroo Installation Script
# ==============================================================================
# Is script ke zariye Panaroo aur uski dependencies Conda environment mein
# install ki jayengi.
# ==============================================================================

# Abort on error
set -e

ENV_NAME="panaroo"
PYTHON_VERSION="3.9"

echo "------------------------------------------------------------"
echo "Starting Panaroo installation..."
echo "------------------------------------------------------------"

# Check if conda is installed
if ! command -v conda &> /dev/null; then
    echo "Error: Conda is not installed. Please install Miniconda or Anaconda first."
    exit 1
fi

# Create conda environment
echo "Creating conda environment: $ENV_NAME with Python $PYTHON_VERSION..."
conda create -n "$ENV_NAME" python="$PYTHON_VERSION" -y

# Activate environment
# Note: In a script, we use 'source' or 'conda activate' depends on shell config
# This is a general way for bash
eval "$(conda shell.bash hook)"
conda activate "$ENV_NAME"

# Install dependencies (mamba set as default for speed if available, else conda)
if command -v mamba &> /dev/null; then
    echo "Installing Panaroo using mamba..."
    mamba install -c conda-forge -c bioconda -c defaults 'panaroo>=1.3' mafft cd-hit -y
else
    echo "Installing Panaroo using conda (this might take a while)..."
    conda install -c conda-forge -c bioconda -c defaults 'panaroo>=1.3' mafft cd-hit -y
fi

echo "------------------------------------------------------------"
echo "Installation Finished!"
echo "To use Panaroo, run: conda activate $ENV_NAME"
echo "------------------------------------------------------------"
