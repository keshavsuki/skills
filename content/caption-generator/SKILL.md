---
name: caption-generator
description: Convert a script into platform native captions for Instagram, TikTok, YouTube Shorts, X, and LinkedIn. Each platform gets a distinct treatment. Use whenever a script is finalized.
---

# Caption Generator

Take a finalized script and produce captions tuned to each platform. Never paste the same text across platforms.

## Input

A short-form script with HOOK, BODY, PAYOFF, CTA sections.

## Per platform treatment

### Instagram Reels
- 1 to 3 short sentences plus 1 line CTA
- Conversational voice, written like the user is talking to one person
- Up to 5 hashtags, only if they are specific (no `#contentcreator`)
- No emojis

Example shape:
```
Most operators are doing this wrong.
Here is the version that actually saves time.
Save this if you are about to hire a VA.
```

### TikTok
- 1 sentence
- Punchy, curiosity led
- Up to 3 hashtags

Example shape:
```
Stop hiring VAs. Try this first. #operators #ai
```

### YouTube Shorts
- 1 sentence with a search keyword
- Plus 1 sentence that includes the audience name and the outcome
- Up to 3 hashtags

Example shape:
```
How operators are using Claude to replace VAs.
Built for agency owners who want their team free of admin work.
#claude #operators #ai
```

### X (Twitter)
- The hook of the script verbatim, then 1 line
- Native to X. Do not lift the IG caption
- No hashtags

Example shape:
```
Most operators are hiring VAs to fix the wrong problem.

The problem is not lack of hands. It is lack of leverage. Watch this.
```

### LinkedIn
- 3 short paragraphs, line broken
- Operator voice
- No emojis, no hashtags
- The first line is the hook of the script
- Last line is a soft CTA or a question

Example shape:
```
Most operators are hiring VAs to fix the wrong problem.

The problem is not capacity. It is leverage.

If you are stuck doing the same thing every day, the next hire is not human. Reply with what you are stuck on. I will tell you what to automate first.
```

## Output shape

Return all 5 captions in this exact order, with platform headers as bold:

```
**Instagram**
<caption>

**TikTok**
<caption>

**YouTube Shorts**
<caption>

**X**
<caption>

**LinkedIn**
<caption>
```

## Rules

- No emojis on any platform
- No keyword stuffing
- Never repeat the same caption verbatim across platforms
- Maximum 5 hashtags total per caption
