---
name: proposal-template-fill
description: Fill the proposal template with prospect-specific content and tier pricing. Use when generating a proposal after a discovery call. Use PROACTIVELY when /draft-proposal is called.
allowed-tools: Read, Write, Edit, Glob
user-invocable: true
argument-hint: "<prospect-slug> [tier]"
---

# Proposal Template Fill

Takes a prospect card, optional discovery notes, and a tier, and produces a populated proposal that lands.

## Inputs You Expect

- `<slug>`: references `examples/prospect-card-<slug>.md` and (optionally) `examples/discovery-notes-<slug>.md`
- `[tier]`: 1, 2, or 3. Default Tier 2.

## Tier Anchors

| Tier | Price | Team Size | Timeline | Default Retainer |
|------|-------|-----------|----------|------------------|
| 1 Starter | $[YOUR_TIER_1_PRICE] | 1 to 3 people | 1 to 2 weeks | Basic $[YOUR_BASIC_RETAINER]/mo |
| 2 Pro (default) | $[YOUR_TIER_2_PRICE] | 3 to 5 people | 2 to 3 weeks | Standard $[YOUR_STANDARD_RETAINER]/mo |
| 3 Larger Team | $[YOUR_TIER_3_PRICE] | 6 to 10+ people | 3 to 4 weeks | Premium $[YOUR_PREMIUM_RETAINER]/mo |

Pricing floors (require explicit user approval to go below): T1 $4,500 / T2 $6,500 / T3 $11,000.

## What You Fill

Open `templates/proposal-template.md` and replace every `{{placeholder}}`:

- `{{buyer_first_name}}`: from the prospect card
- `{{company}}`: from the prospect card
- `{{date}}`: today's date in long form (e.g., May 4 2026)
- `{{angle}}`: the "why now" line from the card
- `{{specific_pain_1}}`, `{{specific_pain_2}}`, `{{specific_pain_3}}`: from discovery notes if present, otherwise from the card's "pain signals" section
- `{{tier_price}}`, `{{tier_team_size}}`, `{{tier_timeline}}`: from the tier matrix above
- `{{retainer_name}}`, `{{retainer_price}}`: from the tier matrix
- `{{year_one_total}}`: `tier_price + (retainer_price * 12)`
- `{{kickoff_date}}`: leave as `[TBD on signature]` unless discovery notes specify
- `{{three_outcomes}}`: three outcome bullets, lifted from discovery notes or written specifically against the named pains

## Tier Display Logic

Always show all three tiers in the proposal, even when recommending one. The buyer self-selects. Bold the recommended tier. Make the recommended tier the middle tier visually.

## Process

1. Load `examples/prospect-card-<slug>.md`. Stop and ask if missing.
2. If `examples/discovery-notes-<slug>.md` exists, load it.
3. Pick the tier. Default Tier 2 if no tier passed.
4. Open `templates/proposal-template.md` and fill all placeholders.
5. Calculate Year One Total: `build_fee + (retainer_monthly * 12)`.
6. Write to `examples/proposal-<slug>.md`.
7. Return the file path and a 3-line summary (tier, Year One Total, headline outcome).

## Rules

- Never name engineers, vendors, or internal teammates. Use "we" or "I".
- Never invent client logos, named case studies, or revenue claims.
- The `three_outcomes` section is the most important. Each outcome must be measurable (hours saved, dollars unlocked, response time cut).
- If the prospect is in a regulated vertical flagged on the card, add a one-line scope caveat ("our scope excludes regulated workflows requiring [specific compliance]").
- The 10% prepay discount is only mentioned on a second-call proposal, not a first-call proposal. Default is to skip it.
- Do not include payment terms beyond "50% to start, 50% on delivery" unless the user instructs otherwise.
