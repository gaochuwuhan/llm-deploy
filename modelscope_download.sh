#!/bin/bash
set -e

# 目标路径
TARGET_PATH="/mnt/d/dev/github/llm-deploy/models/llm/Qwen3-1.7B"

# 创建目录（如果不存在）
mkdir -p "$TARGET_PATH"

# 下载模型（使用 ModelScope CLI）
modelscope download Qwen/Qwen3-1.7B --local_dir "$TARGET_PATH"
