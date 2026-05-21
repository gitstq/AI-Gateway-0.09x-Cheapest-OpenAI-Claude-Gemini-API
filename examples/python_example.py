"""
BlueEagle AI Gateway - Python 调用示例
蓝鹰AI网关 Python Example

官方网站: https://ahg.codes
Base URL: https://ahg.codes/v1
"""

from openai import OpenAI

# ============================================
# 配置 | Configuration
# ============================================
API_KEY = "YOUR_API_KEY"  # 替换为你的蓝鹰API Key | Replace with your BlueEagle API Key
BASE_URL = "https://ahg.codes/v1"

# 初始化客户端 | Initialize client
client = OpenAI(
    api_key=API_KEY,
    base_url=BASE_URL
)


# ============================================
# 示例1: 基础对话 | Basic Chat Completion
# ============================================
def basic_chat():
    """基础对话示例"""
    print("=" * 50)
    print("示例1: 基础对话 | Basic Chat")
    print("=" * 50)

    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "You are a helpful assistant."},
            {"role": "user", "content": "你好，请介绍一下蓝鹰AI网关的核心优势。"}
        ],
        temperature=0.7,
        max_tokens=1024
    )

    print(f"模型: {response.model}")
    print(f"回复: {response.choices[0].message.content}")
    print(f"Token用量: {response.usage}")
    print()


# ============================================
# 示例2: 流式输出 | Streaming Response
# ============================================
def streaming_chat():
    """流式输出示例"""
    print("=" * 50)
    print("示例2: 流式输出 | Streaming Chat")
    print("=" * 50)

    stream = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "user", "content": "用Python写一个快速排序算法"}
        ],
        stream=True,
        temperature=0.3
    )

    print("回复: ", end="", flush=True)
    for chunk in stream:
        if chunk.choices[0].delta.content:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print("\n")


# ============================================
# 示例3: Claude模型调用 | Claude Model
# ============================================
def claude_chat():
    """Claude模型调用示例"""
    print("=" * 50)
    print("示例3: Claude模型 | Claude Chat")
    print("=" * 50)

    response = client.chat.completions.create(
        model="claude-3-5-sonnet-20241022",
        messages=[
            {"role": "user", "content": "Explain quantum computing in simple terms."}
        ],
        temperature=0.7,
        max_tokens=1024
    )

    print(f"模型: {response.model}")
    print(f"回复: {response.choices[0].message.content}")
    print()


# ============================================
# 示例4: Gemini模型调用 | Gemini Model
# ============================================
def gemini_chat():
    """Gemini模型调用示例"""
    print("=" * 50)
    print("示例4: Gemini模型 | Gemini Chat")
    print("=" * 50)

    response = client.chat.completions.create(
        model="gemini-2.5-pro",
        messages=[
            {"role": "user", "content": "What are the latest advances in AI?"}
        ],
        temperature=0.7,
        max_tokens=1024
    )

    print(f"模型: {response.model}")
    print(f"回复: {response.choices[0].message.content}")
    print()


# ============================================
# 示例5: 多轮对话 | Multi-turn Conversation
# ============================================
def multi_turn_chat():
    """多轮对话示例"""
    print("=" * 50)
    print("示例5: 多轮对话 | Multi-turn Chat")
    print("=" * 50)

    messages = [
        {"role": "system", "content": "你是一个专业的技术顾问。"},
        {"role": "user", "content": "什么是API网关？"},
        {"role": "assistant", "content": "API网关是一种服务器，是系统的统一入口..."},
        {"role": "user", "content": "蓝鹰AI网关有什么特别之处？"}
    ]

    response = client.chat.completions.create(
        model="gpt-4o",
        messages=messages,
        temperature=0.7
    )

    print(f"回复: {response.choices[0].message.content}")
    print()


# ============================================
# 主函数 | Main
# ============================================
if __name__ == "__main__":
    print("🦅 蓝鹰AI网关 Python 调用示例")
    print("   BlueEagle AI Gateway Python Examples")
    print(f"   官方网站: https://ahg.codes")
    print()

    # 安装依赖: pip install openai
    # Install dependency: pip install openai

    basic_chat()
    # streaming_chat()    # 取消注释以运行流式示例 | Uncomment to run streaming example
    # claude_chat()       # 取消注释以运行Claude示例 | Uncomment to run Claude example
    # gemini_chat()       # 取消注释以运行Gemini示例 | Uncomment to run Gemini example
    # multi_turn_chat()   # 取消注释以运行多轮对话示例 | Uncomment to run multi-turn example
