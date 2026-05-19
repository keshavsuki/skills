---
name: email-cadence
description: Draft and manage a 5-touch follow-up cadence (Day 0, 3, 7, 14, 21). Use when drafting outreach, when the user asks "what is the next touch", or when checking which day a prospect is on. Use PROACTIVELY whenever a cold email is being written.
allowed-tools: Read, Write, Edit, Glob
user-invocable: true
argument-hint: "<prospect-slug> [touch-number]"
---

# Email Cadence

A 5-touch sequence designed to get a yes, a no, or a clear "not now". No more babysitting prospects who never reply.

## The Cadence

| Touch | Day | Goal | Length |
|-------|-----|------|--------|
| 1 | Day 0 | First contact | 90 words |
| 2 | Day 3 | Value drop, no ask | 60 words |
| 3 | Day 7 | Re-ask, new angle | 50 words |
| 4 | Day 14 | Breakup | 30 words |
| 5 | Day 21 | Revival, new hook | 40 words |

Total elapsed time: 21 days. If they have not engaged after touch 5, the cadence ends. They go back to a quarterly check-in list, not a weekly one.

## Touch Anatomy

### Touch 1: Day 0
Specific observation about the company. Implication of that observation. Bridge to what you do. One ask. Subject line is 3 to 5 words, lowercase, no punctuation.

### Touch 2: Day 3
A single useful thing. A teardown of one workflow they probably run, a question that reframes the problem, or a one-line resource. No ask. The goal is to prove you are not a mass sender.

### Touch 3: Day 7
Re-anchor the hook from touch 1. New angle on the same pain. Re-ask for the call but offer a 10-minute slot instead of 15. Lower friction.

### Touch 4: Day 14
The breakup. One question only: "Closing the loop on this. Fair to assume the timing is off?" Six words and a question mark beats six paragraphs.

### Touch 5: Day 21
Light revival. New angle. Reference something that happened in their world in the last 21 days (a hire, a launch, a press mention). Short. The point is to remind them you exist without sounding like a pest.

## Inputs You Expect

- Prospect slug (used to load `examples/prospect-card-<slug>.md`)
- Touch number to draft (optional; if missing, draft all 5)
- Prior touch history if any (load from `examples/outreach-<slug>.md`)

## Process

1. Read the prospect card. Lift the hook from `LinkedIn Signals -> Hook to use in outreach`.
2. Draft the requested touch using the anatomy above.
3. If drafting all 5, ensure each touch has a different angle. Do not repeat the same observation.
4. Write to `examples/outreach-<slug>.md` under the matching `### Touch N` heading.

## Rules

- Each touch should be readable on a phone screen without scrolling
- Each touch should have a different opening line. Never repeat openers.
- If the user has flagged the prospect as KILL or replied, do not generate further touches.
- Subject lines on Touch 2 and 3 should be a `Re:` of the original to thread in their inbox.
- Touch 4 is always sent as a reply to Touch 3, not a new thread.
- Never include pricing in any touch. Pricing arrives after the call.

## Output

Return the touch text only, ready for paste. The orchestrator handles file writes.
