#!/bin/bash
# ============================================
# BlueEagle AI Gateway - curl 调用示例
# 蓝鹰AI网关 curl Example
#
# 官方网站: https://ahg.codes
# Base URL: https://ahg.codes/v1
# ============================================

# 配置 | Configuration
API_KEY="YOUR_API_KEY"  # 替换为你的蓝鹰API Key | Replace with your BlueEagle API Key
BASE_URL="https://ahg.codes/v1"

echo "🦅 蓝鹰AI网关 curl 调用示例"
echo "   BlueEagle AI Gateway curl Examples"
echo "   官方网站: https://ahg.codes"
echo ""

# ============================================
# 示例1: 基础对话 | Basic Chat Completion
# ============================================
echo "=========================================="
echo "示例1: 基础对话 (GPT-4o) | Basic Chat"
echo "=========================================="

curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }'

echo ""
echo ""

# ============================================
# 示例2: Claude模型 | Claude Model
# ============================================
echo "=========================================="
echo "示例2: Claude 3.5 Sonnet | Claude Model"
echo "=========================================="

curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-3-5-sonnet-20241022",
    "messages": [
      {"role": "user", "content": "Explain quantum computing in simple terms."}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-3-5-sonnet-20241022",
    "messages": [
      {"role": "user", "content": "Explain quantum computing in simple terms."}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }'

echo ""
echo ""

# ============================================
# 示例3: Gemini模型 | Gemini Model
# ============================================
echo "=========================================="
echo "示例3: Gemini 2.5 Pro | Gemini Model"
echo "=========================================="

curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "What are the latest advances in AI?"}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "What are the latest advances in AI?"}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }'

echo ""
echo ""

# ============================================
# 示例4: 流式输出 | Streaming Response
# ============================================
echo "=========================================="
echo "示例4: 流式输出 | Streaming Response"
echo "=========================================="

curl -N "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "用一句话介绍蓝鹰AI网关"}
    ],
    "stream": true,
    "temperature": 0.7
  }'

echo ""
echo ""

# ============================================
# 示例5: 查看可用模型列表 | List Available Models
# ============================================
echo "=========================================="
echo "示例5: 查看可用模型 | List Models"
echo "=========================================="

curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}"

echo ""
