---
name: proposal-from-discovery
description: Turn a discovery call transcript or notes into a tailored proposal, scoped from the client's actual situation
inputs: discovery notes (provided ad-hoc), master CLAUDE.md, templates/proposal.md
outputs: onboarding-output/[client-slug]/proposal-v[N].md
---

# Skill: Proposal from Discovery

## What this does

Takes raw discovery call notes (or a transcript) and turns them into a tailored proposal. Pulls the client's actual numbers, language, and constraints into a scoped engagement.

Maya reviews and sends within 48 hours of the discovery call.

## When to run

Run when:
- A discovery call has wrapped and notes are in the working folder
- A prospect requests a "formal proposal" after a verbal yes
- A scope renegotiation is needed mid-engagement (run as `proposal-v2.md`)

## Steps

### 1. Read the inputs
- Master `CLAUDE.md` (services, pricing structure, voice)
- `agents/operations/CLAUDE.md` (delivery model)
- The discovery notes (ad-hoc location — usually `discovery/[client-slug].md`)
- `templates/proposal.md` (canonical proposal skeleton)

### 2. Extract from the discovery notes

Pull out, exactly:
- **Their words for their problem.** Use their phrasing in the proposal, not ours. If they said "we're stuck around $4M", that goes in the proposal as "you're stuck around $4M" — not "you're experiencing growth plateau."
- **Numbers they cited.** Revenue, headcount, runway, target.
- **Constraints.** Budget caps, timeline boxes, internal politics, prior failed engagements.
- **What they explicitly said no to.** (e.g., "we don't want a year-long retainer.")

If any of these are missing from the discovery notes, flag in `discovery-gaps.md` for Maya to fill before sending.

### 3. Pick the engagement type

Based on what came up in discovery:
- **Audit ($8K)** — they need diagnosis before commitment, or budget < $20K total
- **Retainer ($6K/mo)** — they have a clear ongoing need and capacity
- **Fractional CMO ($12K/mo)** — they explicitly need leadership ownership, no in-house head of marketing

If discovery doesn't make the choice obvious: default to Audit and structure it so it converts to a retainer at completion.

### 4. Build the proposal

Sections (use `templates/proposal.md` skeleton):

#### Cover
- Their company name, today's date, valid through (14 days)
- One-sentence situation statement using THEIR words

#### What we heard
- 3–5 bullets pulling directly from discovery
- This is the part that sells. They feel understood when they read it.

#### What we'll do
- The scoped engagement — concrete deliverables, not vague outcomes
- Each deliverable has a date

#### How we'll measure
- 3 KPIs locked at scope
- Baseline + target for each

#### Timeline
- Specific dates, not "we'll move quickly"

#### Investment
- Pricing per the engagement type from master CLAUDE.md
- Payment terms (50% deposit, 50% at midpoint for audits; monthly for retainers; quarterly billed monthly for Fractional CMO)

#### Why us
- 2 specific case studies that match their situation (Sterling, Blackwell, Northpoint, or others)
- Pick by industry / engagement type / revenue band fit, not by what's most impressive

#### Next step
- Specific. "Reply with a yes by Friday and we kick off Tuesday." Not "let me know."

### 5. Voice rules

- Maya's tone: smart, slightly impatient, no fluff
- No "We are excited to..." openers
- No "ROI", "value-add", "synergistic" — see banned word list
- Numbers and dates are specific, never "soon" or "quickly"

### 6. Output

Write to `onboarding-output/[client-slug]/proposal-v1.md`.

If renegotiating scope mid-engagement, write `proposal-v2.md` and reference v1.

### 7. Notify

Append to `onboarding-output/proposals-log.md`:
```
[YYYY-MM-DD HH:MM] [Client Name] proposal v1 drafted. Engagement: [type]. Investment: $[amount]. Status: ready for Maya review.
```

## Quality checks before output

- [ ] "What we heard" section uses the prospect's exact phrasing, not paraphrase
- [ ] 3 KPIs with baseline + target values
- [ ] Specific dates throughout
- [ ] 2 case studies chosen for fit, not impressiveness
- [ ] No banned words
- [ ] "Next step" is a specific ask with a deadline

## What success looks like

Maya reviews in 10 minutes and sends. If she has to rewrite the "What we heard" section, the skill missed the point of discovery — go back and re-extract.
