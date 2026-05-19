---
name: decision-journal
description: Create a new decision journal entry at memory/decisions/YYYY-MM-DD-slug.md. Use when a major decision is made — tech stack, pricing, hiring, vendor commitment, scope cut. Includes Review Date + Expected Outcome.
---

# Decision Journal

## What this skill does

Creates a new file at `memory/decisions/YYYY-MM-DD-slug.md` capturing a decision with full context.

## When to fire

A decision warrants a journal entry when BOTH:
1. **Multi-party impact** — affects more than today's task, sets precedent, or commits resources
2. **Reversal cost** — undoing it later costs real time or money

If both true → create the entry. If not both → it's just a small choice, skip.

**Examples that pass:**
- Tech stack choice ("Supabase as default DB")
- Pricing decision ("$5K floor for new clients")
- Hiring choice ("Hire Zohaib full-time")
- Vendor commitment ("12-month Postmark contract")
- Scope cut on a big project ("Drop mobile from V1")

**Examples that fail:**
- "Used semicolons in this file" (no multi-party impact)
- "Picked blue for the button" (low reversal cost)
- "Replied to Bob's email" (no precedent)

## File template

```markdown
# YYYY-MM-DD: <one-line decision title>

## Context
<2-4 sentences. What's the situation? Why is a decision needed now? What changed?>

## Options Considered
1. <Option A — name + brief>
2. <Option B — name + brief>
3. <Option C — name + brief>
4. (optional) <Option D>

## Decision
**<Chosen option name>.** <1-2 sentences on the why.>

## Expected Outcome
- <Specific outcome bullet>
- <Specific outcome bullet>
- <Specific outcome bullet>

## Review Date
<YYYY-MM-DD> — <trigger condition or simply "3-month review">

## Actual Outcome
(To be filled after Review Date)
```

## Slug rules

- Lowercase
- Words separated by hyphens
- Strip articles (a, the)
- Max 5 words
- Examples: `supabase-default-db`, `5k-pricing-floor`, `zohaib-full-time-hire`

Full path: `memory/decisions/2026-05-19-supabase-default-db.md`

## Context section

What good "Context" looks like:

> Three sub-$5K projects in Q1 all became unprofitable. Same scope creep pattern across all three. Time spent matched a $7K project. Margin erased by client management overhead.

What bad "Context" looks like:

> We need to decide on pricing.

The good version has specifics (count, observed pattern, root cause). It's what future-you needs to remember why this was a real decision.

## Options Considered

Always at least 3 options. If only 2 come up, push for a third (often: "do nothing / status quo"). The point is to show you considered alternatives.

Each option needs:
- A name (1-3 words)
- A brief description (1 line)

Avoid listing implementation details. Save those for the Decision section if needed.

## Expected Outcome

Three specific bullets. Avoid vague:
- ❌ "Better margins"
- ✅ "20% increase in profit margin per project"

If you can't make it specific, the decision isn't grounded enough yet. Pause and think harder.

## Review Date

Always include one. Default rules:
- Tech/architecture decisions: 3 months out
- Pricing decisions: 3 months out
- Hiring/vendor: 6 months out
- Strategic pivots: 6-12 months out

Format: actual date (`2026-08-01`), not relative ("3 months from now").

## Linking back

After creating the file, also:
1. Add a one-line pointer to `MEMORY.md` under `## Decisions`
2. If it relates to an active project, add a note in that project file's `## Decisions Made` section with a link

Example MEMORY.md entry:
```
- [2026-05-19: Supabase as default DB](memory/decisions/2026-05-19-supabase-default-db.md)
```

## When to update vs create new

- **Create new** when the decision is genuinely new
- **Update existing** when revisiting a past decision at its Review Date (fill in `## Actual Outcome`)
- **Never delete** a decision file. Wrong decisions teach the most.

## Common mistakes

- Creating entries for non-decisions (preferences, single-touch choices)
- Skipping the Review Date because it feels arbitrary — set one anyway, it's the loop that makes the journal useful
- Writing the entry in the moment but never coming back at the Review Date — set a calendar reminder
