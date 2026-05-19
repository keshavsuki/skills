---
name: python-ai-patterns
description: Python patterns for building AI applications. Anthropic SDK usage, streaming, Pydantic-based structured output, retry decorators. Use when writing Python that calls Claude or other LLM APIs.
---

# Python AI Patterns

## Project setup

Default stack for new Python AI apps:
- Python 3.11+ (3.12 preferred for typing features)
- `anthropic` SDK for Claude
- `pydantic` for structured output validation
- `python-dotenv` for env vars
- `uv` for dependency management (much faster than pip)

```bash
uv add anthropic pydantic python-dotenv
```

## Anthropic SDK basics

```python
from anthropic import Anthropic

client = Anthropic()  # reads ANTHROPIC_API_KEY from env

response = client.messages.create(
    model="claude-opus-4-7",
    max_tokens=4096,
    messages=[{"role": "user", "content": "Hello"}],
)
print(response.content[0].text)
```

## Streaming

```python
with client.messages.stream(
    model="claude-opus-4-7",
    max_tokens=4096,
    messages=[{"role": "user", "content": prompt}],
) as stream:
    for text in stream.text_stream:
        print(text, end="", flush=True)

    final_message = stream.get_final_message()
```

## Structured output with Pydantic

```python
from pydantic import BaseModel, EmailStr
from typing import Literal
import json, re

class Lead(BaseModel):
    name: str
    email: EmailStr
    intent: Literal["new", "warm", "hot"]
    follow_up_days: int

response = client.messages.create(
    model="claude-opus-4-7",
    max_tokens=1024,
    messages=[{
        "role": "user",
        "content": f"""Extract lead info as JSON matching this schema:
{Lead.model_json_schema()}

Lead description: {raw_text}"""
    }],
)

text = response.content[0].text
match = re.search(r'\{[\s\S]*\}', text)
lead = Lead.model_validate_json(match.group(0))
```

## Retry decorator

```python
import time
from functools import wraps

def retry(attempts=4, base_delay=1):
    def decorator(fn):
        @wraps(fn)
        def wrapper(*args, **kwargs):
            last_err = None
            for i in range(attempts):
                try:
                    return fn(*args, **kwargs)
                except Exception as e:
                    last_err = e
                    status = getattr(e, 'status_code', None) or getattr(getattr(e, 'response', None), 'status_code', None)
                    if status and 400 <= status < 500 and status != 429:
                        raise
                    time.sleep(base_delay * (2 ** i))
            raise last_err
        return wrapper
    return decorator

@retry(attempts=4)
def call_claude(prompt: str):
    return client.messages.create(
        model="claude-opus-4-7",
        max_tokens=1024,
        messages=[{"role": "user", "content": prompt}],
    )
```

## Tool use (Claude function calling)

```python
response = client.messages.create(
    model="claude-opus-4-7",
    max_tokens=1024,
    tools=[{
        "name": "get_weather",
        "description": "Get current weather for a city",
        "input_schema": {
            "type": "object",
            "properties": {"city": {"type": "string"}},
            "required": ["city"],
        },
    }],
    messages=[{"role": "user", "content": "What's the weather in SF?"}],
)

tool_use = next((c for c in response.content if c.type == "tool_use"), None)
if tool_use:
    result = my_get_weather(**tool_use.input)
    # Continue conversation with tool_result
```

## Async pattern

For high-throughput pipelines:

```python
from anthropic import AsyncAnthropic
import asyncio

aclient = AsyncAnthropic()

async def process_one(item):
    resp = await aclient.messages.create(
        model="claude-haiku-4-5-20251001",  # cheaper for bulk
        max_tokens=512,
        messages=[{"role": "user", "content": f"Summarize: {item}"}],
    )
    return resp.content[0].text

async def main(items):
    return await asyncio.gather(*[process_one(i) for i in items])
```

## Common gotchas

- `response.content[0]` may not be a text block — check `response.content[0].type`.
- Async SDK uses different class names (`AsyncAnthropic` not `Anthropic`). Mixing them silently doesn't await.
- For bulk processing, use Haiku — it's ~10x cheaper than Opus and usually enough.
- `python-dotenv` only loads `.env` once at import. Edit + reload in dev tools.
