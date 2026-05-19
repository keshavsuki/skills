---
name: enrich-and-draft
description: Score a leads CSV by ICP fit, enrich the top N, draft personalized cold outreach, output to outreach.md
inputs: data/leads.csv, master CLAUDE.md, agents/prospecting/CLAUDE.md
outputs: outreach.md
---

# Skill: Enrich and Draft

## What this does

Takes a CSV of raw leads, scores each by ICP fit using the rubric in `agents/prospecting/CLAUDE.md`, enriches the top N with one specific real-world buying signal each, and drafts personalized cold outreach for each.

The output lands in `outreach.md` for human review. Nothing is sent.

## When to run

Run this when:
- A new lead list has been imported to `data/leads.csv`
- The team wants the morning queue rebuilt
- A specific segment needs targeted outreach (in which case filter the CSV first)

## Steps

### 1. Read the inputs
- Master `CLAUDE.md` (business identity, ICP, voice rules)
- `agents/prospecting/CLAUDE.md` (scoring rubric, drafting rules)
- `data/leads.csv` (the leads to process)

### 2. Score every lead
Apply the rubric:

| Dimension | Weight |
|---|---|
| Revenue band ($1M–$10M) | 25 |
| Team size (10–50) | 20 |
| Industry fit | 20 |
| Buying signal | 25 |
| Founder-led | 10 |

Score = sum across dimensions. Range 0–100.

### 3. Surface the top 10
Sort descending by score. Take top 10. Everything else: write to `outreach-parked.md` with score and reason for parking (single line each).

### 4. For each of the top 10, identify ONE specific buying signal
Buying signals (concrete, not generic):
- Recent funding round (within 90 days)
- Posted a head-of-growth or VP marketing role within 30 days
- Founder appeared on a top podcast (Lenny's, MFM, 20VC) within 60 days
- Public mention of an agency or consulting firm partnership ending
- Public mention of a missed quarter or growth target
- Recently acquired a company (signals integration / scaling pain)
- Hit a public revenue milestone ($5M ARR, $10M ARR) in last 60 days

If you cannot identify a real, specific signal: lower their score by 25 and bump the next lead up. **Never invent a signal.**

### 5. Draft each email per the rules in `agents/prospecting/CLAUDE.md`

Structure (4 sentences max):
1. Specific opener tied to the signal
2. Bridge from signal to a problem we solve
3. Offer with a real comparable case study (Sterling & Hart, Blackwell, Northpoint, or others if you have a closer match)
4. Specific CTA — a 20-min call this Thursday or Friday

Subject line: ≤5 words.

### 6. Write to `outreach.md`

Format:
```
# Outreach Queue — [today's date]

## 1. [Name], [Title] @ [Company]
- Score: [N]/100
- Signal: [the specific buying signal]
- Subject: [≤5 words]

[email body, 4 sentences max]

---

## 2. ...
```

End with one summary line:
```
Summary: 50 leads scored. Top 10 score range [X]–[Y]. Most common signal type: [type].
```

## Quality checks before output

- [ ] Every email is ≤4 sentences
- [ ] No banned words from the do-not-say list
- [ ] Every signal cited is real, not invented
- [ ] Subject lines are ≤5 words
- [ ] CTAs are specific (named days)
- [ ] Voice matches master CLAUDE.md (Maya's tone)

## What success looks like

A queue that Maya can read top-to-bottom in 90 seconds and approve or kick back. If she has to rewrite more than 2 of 10 emails, the skill needs tuning.
