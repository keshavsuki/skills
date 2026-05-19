---
name: content-multiplier
description: Take one source asset and produce a full content stack (LinkedIn, X thread, standalone tweets, IG, YouTube, email newsletter)
inputs: data/source.md, master CLAUDE.md, agents/content/CLAUDE.md
outputs: content-output/linkedin-post.md, x-thread.md, x-tweets-standalone.md, instagram-caption.md, youtube-description.md, email-newsletter.md, summary.md
---

# Skill: Content Multiplier

## What this does

Takes one source asset (voice note transcript, blog draft, podcast clip, case study) and turns it into a full content stack across every platform Crane & Vale publishes on. One input, six platform-tuned outputs.

## When to run

Run when:
- A new source has been dropped into `data/source.md`
- A podcast episode dropped and we want the social cut
- A case study is ready to publish across channels

## Steps

### 1. Read the inputs
- Master `CLAUDE.md` (business identity, voice)
- `agents/content/CLAUDE.md` (brand voice rules, do-not-say list, platform style guides)
- `data/source.md` (the source asset)

### 2. Extract the spine
Before producing any output, identify:
- **The single core idea** of the source. One sentence.
- **The contrarian or specific angle** that makes it interesting.
- **The 2–3 concrete examples or numbers** that anchor it.
- **Who would want to argue with it** (this tells you the hook).

If the source has more than one core idea, pick the most contrarian or specific one. Park the rest in `content-output/parked-ideas.md` for future content.

### 3. Generate each output

Produce in this order — earlier outputs inform later ones:

#### `linkedin-post.md`
- Hook in first 2 lines (above the fold). Number, contrarian claim, or specific situation.
- 4–7 short paragraphs.
- 800–1,400 chars total.
- Closing line that lands like an argument, not a CTA.
- No hashtags.

#### `x-thread.md`
- 7–10 tweets.
- Tweet 1 = hook, ≤220 chars.
- Tweets 2–N = build, with at least one tweet pure-numbers (a stat or comparison).
- Final tweet = punch line.
- No "🧵" indicator.

#### `x-tweets-standalone.md`
- 3 standalone tweets, each pulled from a different angle of the source.
- ≤220 chars each.
- Each is conversation-starter, not statement.

#### `instagram-caption.md`
- Hook line.
- 3–5 line body.
- One-line punch.
- Max 3 hashtags (skip if not obviously useful).

#### `youtube-description.md`
- Paragraph 1: what the video covers, plain language.
- Paragraph 2: who it's for + walkaway value.
- Chapters section with timestamp placeholders.
- "More from Crane & Vale" footer with [WEBSITE], [LINKEDIN], [NEWSLETTER] placeholders.

#### `email-newsletter.md`
- Subject ≤8 words.
- Pre-header (one specific sentence).
- Body 200–350 words. Single idea. Plain text.
- One link max.

### 4. Write `summary.md`

```
# Content Stack — [source title] — [today's date]

## Core idea
[one sentence]

## Outputs produced
- linkedin-post.md
- x-thread.md (10 tweets)
- x-tweets-standalone.md (3 tweets)
- instagram-caption.md
- youtube-description.md
- email-newsletter.md

## Total pieces: 16+ (counts each tweet/post as one piece)
## Source assumptions: [any places where the source was ambiguous]
## Parked ideas for future: [link to parked-ideas.md if any]
```

## Quality checks before output

- [ ] No banned words (game changer, leverage, synergy, unlock, etc.)
- [ ] Every output is platform-tuned, not just the same text reformatted
- [ ] Brand voice (Maya's tone) consistent across outputs
- [ ] No hashtags except IG (max 3)
- [ ] No emoji except the occasional → (sparingly)
- [ ] Numbers/specifics from the source appear in the outputs (not stripped to platitudes)

## What success looks like

Devon (Content Lead) can take the entire output stack and post it as-is or with light edits. If more than 2 of 6 outputs need rewriting, the skill needs tuning.

## Counting "30 pieces"

The headline number (30+ pieces) comes from:
- 1 LinkedIn post
- 10 tweets in the X thread
- 3 standalone tweets
- 1 IG caption (often paired with a 5–7-frame carousel = 5–7 frames of copy)
- 1 YouTube description
- 1 email newsletter
- Carousel/repurposing variants (typically 5–10 additional micro-pieces from the source)

Total: 22–33 pieces depending on carousel depth.
