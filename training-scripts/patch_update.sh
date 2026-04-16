#!/bin/bash
# Overwrites verl files with custom versions.

set -e  # stop on error

USE_MEGATRON=${USE_MEGATRON:-0}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --megatron)
            USE_MEGATRON=1
            shift
            ;;
        *)
            echo "Unknown argument: $1"
            echo "Usage: $0 [--megatron]"
            exit 1
            ;;
    esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

patch_file () {
    local source="$1"
    local target="$2"

    if [[ ! -f "$source" ]]; then
        echo "❌ Missing source: $source"
        exit 1
    fi

    if [[ ! -d "$(dirname "$target")" ]]; then
        echo "❌ Target directory missing: $(dirname "$target")"
        exit 1
    fi

    cp "$source" "$target"
    echo "✅ Patched: $target"
}

patch_file "$SCRIPT_DIR/config/dataset_info.json" \
           "$SCRIPT_DIR/../LlamaFactory/data/dataset_info.json"

patch_file "$SCRIPT_DIR/config/qwen3_lora_sft.yaml" \
           "$SCRIPT_DIR/../LlamaFactory/qwen3_lora_sft.yaml"

patch_file "$SCRIPT_DIR/config/qwen3_full_sft.yaml" \
           "$SCRIPT_DIR/../LlamaFactory/qwen3_full_sft.yaml"

patch_file "$SCRIPT_DIR/data/output_sharegpt_clean.jsonl" \
           "$SCRIPT_DIR/../LlamaFactory/data/output_sharegpt_clean.jsonl"

patch_file "$SCRIPT_DIR/data/output_sharegpt_acc.jsonl" \
           "$SCRIPT_DIR/../LlamaFactory/data/output_sharegpt_acc.jsonl"
