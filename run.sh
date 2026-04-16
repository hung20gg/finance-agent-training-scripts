#!/bin/bash
set -e

# Login to Weights & Biases (wandb) for experiment tracking
wandb login

# Defaults
SIZE="small"
MULTI_GPU=0
BACKEND="fsdp"
DEMO=0


# Validate size

export SIZE="$SIZE"
export BACKEND="$BACKEND"

echo "========================================"
echo "Load training environment and dependencies"
echo "========================================"

bash training-scripts/patch_update.sh



SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# # Copy the training-scripts/ under the verl/

# cp -r "$SCRIPT_DIR/training-scripts" "$SCRIPT_DIR/verl/"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
mkdir -p "$SCRIPT_DIR/logs"
LOG_FILE="$SCRIPT_DIR/logs/training_${SIZE}_${TIMESTAMP}.log"

cd ${SCRIPT_DIR}/LlamaFactory

llamafactory-cli train qwen3_full_sft.yaml 
