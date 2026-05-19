---
name: typescript-ai-patterns
description: TypeScript patterns for building AI applications. Tool definitions, streaming responses, error retries, structured output with Zod. Use when writing TypeScript code that calls Anthropic, OpenAI, or other LLM APIs.
---

# TypeScript AI Patterns

## Project setup

For new AI apps, default stack:
- Node.js 20+ or Bun
- `@anthropic-ai/sdk` for Claude (preferred)
- `zod` for structured output validation
- `dotenv` for env vars

```bash
npm i @anthropic-ai/sdk zod dotenv
```

## Anthropic SDK basics

```typescript
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic(); // reads ANTHROPIC_API_KEY from env

const response = await client.messages.create({
  model: "claude-opus-4-7",
  max_tokens: 4096,
  messages: [{ role: "user", content: "Hello" }],
});

console.log(response.content[0].text);
```

## Streaming

For UX where users see tokens arrive in real time:

```typescript
const stream = await client.messages.stream({
  model: "claude-opus-4-7",
  max_tokens: 4096,
  messages: [{ role: "user", content: prompt }],
});

for await (const event of stream) {
  if (event.type === "content_block_delta") {
    process.stdout.write(event.delta.text);
  }
}

const finalMessage = await stream.finalMessage();
```

## Structured output with Zod

For when you need parsed JSON from the model:

```typescript
import { z } from "zod";

const Lead = z.object({
  name: z.string(),
  email: z.string().email(),
  intent: z.enum(["new", "warm", "hot"]),
  followUpDays: z.number().int().min(1).max(30),
});

const response = await client.messages.create({
  model: "claude-opus-4-7",
  max_tokens: 1024,
  messages: [{
    role: "user",
    content: `Extract lead info as JSON matching this schema:\n${JSON.stringify(Lead.shape)}\n\nLead description: ${rawText}`
  }],
});

const text = response.content[0].text;
const json = JSON.parse(text.match(/\{[\s\S]*\}/)?.[0] ?? "{}");
const lead = Lead.parse(json); // throws if invalid
```

## Retry with exponential backoff

For production code that hits any external API:

```typescript
async function withRetry<T>(fn: () => Promise<T>, attempts = 4): Promise<T> {
  let lastErr: unknown;
  for (let i = 0; i < attempts; i++) {
    try { return await fn(); }
    catch (err: any) {
      lastErr = err;
      const status = err?.status ?? err?.response?.status;
      // Don't retry 4xx (except 429)
      if (status >= 400 && status < 500 && status !== 429) throw err;
      await new Promise(r => setTimeout(r, 2 ** i * 1000));
    }
  }
  throw lastErr;
}
```

## Tool use (Claude function calling)

```typescript
const response = await client.messages.create({
  model: "claude-opus-4-7",
  max_tokens: 1024,
  tools: [{
    name: "get_weather",
    description: "Get current weather for a city",
    input_schema: {
      type: "object",
      properties: { city: { type: "string" } },
      required: ["city"],
    },
  }],
  messages: [{ role: "user", content: "What's the weather in SF?" }],
});

const toolUse = response.content.find(c => c.type === "tool_use");
// Execute the tool, then continue the conversation with the result
```

## Common gotchas

- The `content` array can have multiple blocks (text + tool_use). Don't assume `content[0]` is always text.
- Streaming events come in many types — only handle the ones you care about (`content_block_delta`, `message_stop`).
- Zod's `.parse()` throws; use `.safeParse()` if you want to handle invalid JSON gracefully.
- Long contexts (100K+ tokens) — enable prompt caching to avoid paying for the prefix on every call.
