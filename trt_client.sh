curl http://localhost:8888/v1/chat/completions \
  -N \
  -H "Content-Type: application/json" \
  -d '{
    "model": "Qwen3-1.7B",
    "messages": [
      {"role": "system", "content": "你是一个牙医。"},
      {"role": "user", "content": "请告诉我如何正确刷牙？"}
    ],
    "stream": true
  }'