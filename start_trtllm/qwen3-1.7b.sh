#!/bin/bash

#https://developer.nvidia.com/zh-cn/blog/modelscope-nvidia-tensorrt-llm-pytorch-qwen3/
set -e  # 任意命令失败则退出

echo '✅ TensorRT-LLM 容器启动中...'



echo "🚀 启动 trtllm-serve..."

exec trtllm-serve \
  /workspace/models/llm/Qwen3-1.7B/ \
  --host 0.0.0.0 \
  --port 8888 \
  --backend pytorch \
  --max_batch_size 8 \
  --max_num_tokens 8192 \
  --max_seq_len 32768 \
  --tp_size 1 \
  --ep_size 1 \
  --pp_size 1 \
  --kv_cache_free_gpu_memory_fraction 0.85 \
  --extra_llm_api_options /workspace/models/llm/Qwen3-8B/trt-extra-llm-api-config.yml
