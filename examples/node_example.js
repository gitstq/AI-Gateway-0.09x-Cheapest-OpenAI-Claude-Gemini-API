/**
 * BlueEagle AI Gateway - Node.js 调用示例
 * 蓝鹰AI网关 Node.js Example
 *
 * 官方网站: https://ahg.codes
 * Base URL: https://ahg.codes/v1
 */

import OpenAI from "openai";

// ============================================
// 配置 | Configuration
// ============================================
const API_KEY = "YOUR_API_KEY"; // 替换为你的蓝鹰API Key | Replace with your BlueEagle API Key
const BASE_URL = "https://ahg.codes/v1";

// 初始化客户端 | Initialize client
const client = new OpenAI({
  apiKey: API_KEY,
  baseURL: BASE_URL,
});

// ============================================
// 示例1: 基础对话 | Basic Chat Completion
// ============================================
async function basicChat() {
  console.log("=".repeat(50));
  console.log("示例1: 基础对话 | Basic Chat");
  console.log("=".repeat(50));

  const response = await client.chat.completions.create({
    model: "gpt-4o",
    messages: [
      { role: "system", content: "You are a helpful assistant." },
      { role: "user", content: "你好，请介绍一下蓝鹰AI网关的核心优势。" },
    ],
    temperature: 0.7,
    max_tokens: 1024,
  });

  console.log(`模型: ${response.model}`);
  console.log(`回复: ${response.choices[0].message.content}`);
  console.log(`Token用量:`, response.usage);
  console.log();
}

// ============================================
// 示例2: 流式输出 | Streaming Response
// ============================================
async function streamingChat() {
  console.log("=".repeat(50));
  console.log("示例2: 流式输出 | Streaming Chat");
  console.log("=".repeat(50));

  const stream = await client.chat.completions.create({
    model: "gpt-4o",
    messages: [
      { role: "user", content: "用JavaScript写一个快速排序算法" },
    ],
    stream: true,
    temperature: 0.3,
  });

  process.stdout.write("回复: ");
  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content;
    if (content) {
      process.stdout.write(content);
    }
  }
  console.log("\n");
}

// ============================================
// 示例3: Claude模型调用 | Claude Model
// ============================================
async function claudeChat() {
  console.log("=".repeat(50));
  console.log("示例3: Claude模型 | Claude Chat");
  console.log("=".repeat(50));

  const response = await client.chat.completions.create({
    model: "claude-3-5-sonnet-20241022",
    messages: [
      { role: "user", content: "Explain quantum computing in simple terms." },
    ],
    temperature: 0.7,
    max_tokens: 1024,
  });

  console.log(`模型: ${response.model}`);
  console.log(`回复: ${response.choices[0].message.content}`);
  console.log();
}

// ============================================
// 示例4: Gemini模型调用 | Gemini Model
// ============================================
async function geminiChat() {
  console.log("=".repeat(50));
  console.log("示例4: Gemini模型 | Gemini Chat");
  console.log("=".repeat(50));

  const response = await client.chat.completions.create({
    model: "gemini-2.5-pro",
    messages: [
      { role: "user", content: "What are the latest advances in AI?" },
    ],
    temperature: 0.7,
    max_tokens: 1024,
  });

  console.log(`模型: ${response.model}`);
  console.log(`回复: ${response.choices[0].message.content}`);
  console.log();
}

// ============================================
// 主函数 | Main
// ============================================
async function main() {
  console.log("🦅 蓝鹰AI网关 Node.js 调用示例");
  console.log("   BlueEagle AI Gateway Node.js Examples");
  console.log("   官方网站: https://ahg.codes");
  console.log();

  // 安装依赖: npm install openai
  // Install dependency: npm install openai

  await basicChat();
  // await streamingChat();  // 取消注释以运行流式示例 | Uncomment to run streaming example
  // await claudeChat();     // 取消注释以运行Claude示例 | Uncomment to run Claude example
  // await geminiChat();     // 取消注释以运行Gemini示例 | Uncomment to run Gemini example
}

main().catch(console.error);
